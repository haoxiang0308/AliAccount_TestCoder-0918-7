// PlayerInputHandler.cpp - Unreal Engine Player Input Handler Class
#include "PlayerInputHandler_93f2a4b.h"
#include "Engine/Engine.h"
#include "GameFramework/PlayerController.h"
#include "Components/InputComponent.h"

// Constructor
APlayerInputHandler_93f2a4b::APlayerInputHandler_93f2a4b()
{
    // Enable ticking
    PrimaryActorTick.bCanEverTick = true;

    // Create a root component
    RootComponent = CreateDefaultSubobject<USceneComponent>(TEXT("RootComponent"));
}

// Called when the game starts or when spawned
void APlayerInputHandler_93f2a4b::BeginPlay()
{
    Super::BeginPlay();

    // Bind input functions if we have a player controller
    if (APlayerController* PlayerController = Cast<APlayerController>(GetController()))
    {
        if (UInputComponent* InputComponent = PlayerController->InputComponent)
        {
            // Bind axis mappings
            InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler_93f2a4b::MoveForward);
            InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler_93f2a4b::MoveRight);
            
            // Bind action mappings
            InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler_93f2a4b::Jump);
            InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler_93f2a4b::Fire);
        }
    }
}

// Called every frame
void APlayerInputHandler_93f2a4b::Tick(float DeltaTime)
{
    Super::Tick(DeltaTime);
}

// Called to bind functionality to input
void APlayerInputHandler_93f2a4b::SetupPlayerInputComponent(UInputComponent* PlayerInputComponent)
{
    Super::SetupPlayerInputComponent(PlayerInputComponent);
}

// Movement functions
void APlayerInputHandler_93f2a4b::MoveForward(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the forward direction
        AddMovementInput(GetActorForwardVector(), Value);
        
        // Optional: Log the movement
        if (GEngine)
        {
            GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Green, FString::Printf(TEXT("Moving Forward: %f"), Value));
        }
    }
}

void APlayerInputHandler_93f2a4b::MoveRight(float Value)
{
    if (Value != 0.0f)
    {
        // Add movement in the right direction
        AddMovementInput(GetActorRightVector(), Value);
        
        // Optional: Log the movement
        if (GEngine)
        {
            GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Blue, FString::Printf(TEXT("Moving Right: %f"), Value));
        }
    }
}

// Action functions
void APlayerInputHandler_93f2a4b::Jump()
{
    // Handle jump action
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Yellow, TEXT("Jump Action Triggered"));
    }
}

void APlayerInputHandler_93f2a4b::Fire()
{
    // Handle fire action
    if (GEngine)
    {
        GEngine->AddOnScreenDebugMessage(-1, 1.0f, FColor::Red, TEXT("Fire Action Triggered"));
    }
}