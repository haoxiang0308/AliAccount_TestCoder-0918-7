#include "PlayerInputHandler.h"
#include "GameFramework/Character.h"
#include "GameFramework/CharacterMovementComponent.h"
#include "GameFramework/Controller.h"
#include "Camera/CameraComponent.h"
#include "Components/InputComponent.h"

// Sets default values
APlayerInputHandler::APlayerInputHandler()
{
 	// Set this actor to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;

	// Create and set up movement component if this class is based on Character
	if (ACharacter* Character = Cast<ACharacter>(this))
	{
		MovementComponent = Character->GetCharacterMovement();
	}
}

// Called when the game starts or when spawned
void APlayerInputHandler::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Handle forward/backward movement
void APlayerInputHandler::MoveForward(float Value)
{
	if (Value != 0.0f && ACharacter* Character = Cast<ACharacter>(this))
	{
		// Find out which way is forward
		const FRotator Rotation = Character->GetController()->GetControlRotation();
		const FRotator YawRotation(0, Rotation.Yaw, 0);

		// Get forward vector
		const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::X);
		Character->AddMovementInput(Direction, Value);
	}
}

// Handle right/left movement
void APlayerInputHandler::MoveRight(float Value)
{
	if (Value != 0.0f && ACharacter* Character = Cast<ACharacter>(this))
	{
		// Find out which way is right
		const FRotator Rotation = Character->GetController()->GetControlRotation();
		const FRotator YawRotation(0, Rotation.Yaw, 0);

		// Get right vector 
		const FVector Direction = FRotationMatrix(YawRotation).GetUnitAxis(EAxis::Y);
		Character->AddMovementInput(Direction, Value);
	}
}

// Handle looking up/down
void APlayerInputHandler::LookUp(float Value)
{
	if (Value != 0.0f && ACharacter* Character = Cast<ACharacter>(this))
	{
		Character->AddControllerPitchInput(Value);
	}
}

// Handle turning left/right
void APlayerInputHandler::Turn(float Value)
{
	if (Value != 0.0f && ACharacter* Character = Cast<ACharacter>(this))
	{
		Character->AddControllerYawInput(Value);
	}
}

// Handle jumping
void APlayerInputHandler::Jump()
{
	if (ACharacter* Character = Cast<ACharacter>(this))
	{
		Character->Jump();
	}
}