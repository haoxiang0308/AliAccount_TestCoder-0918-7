#include "PlayerInputHandler_8a3b7c9d.h"
#include "Engine/World.h"

// Sets default values for this character's properties
APlayerInputHandler_8a3b7c9d::APlayerInputHandler_8a3b7c9d()
{
 	// Set this character to call Tick() every frame.  You can turn this off to improve performance if you don't need it.
	PrimaryActorTick.bCanEverTick = true;
}

// Called when the game starts or when spawned
void APlayerInputHandler_8a3b7c9d::BeginPlay()
{
	Super::BeginPlay();
	
}

// Called every frame
void APlayerInputHandler_8a3b7c9d::Tick(float DeltaTime)
{
	Super::Tick(DeltaTime);

}

// Called to bind functionality to input
void APlayerInputHandler_8a3b7c9d::SetupInputComponent()
{
	Super::SetupInputComponent();

	if (InputComponent)
	{
		// Bind axis mappings
		InputComponent->BindAxis("MoveForward", this, &APlayerInputHandler_8a3b7c9d::MoveForward);
		InputComponent->BindAxis("MoveRight", this, &APlayerInputHandler_8a3b7c9d::MoveRight);
		InputComponent->BindAxis("LookUp", this, &APlayerInputHandler_8a3b7c9d::LookUp);
		InputComponent->BindAxis("Turn", this, &APlayerInputHandler_8a3b7c9d::Turn);

		// Bind action mappings
		InputComponent->BindAction("Jump", IE_Pressed, this, &APlayerInputHandler_8a3b7c9d::Jump);
		InputComponent->BindAction("Fire", IE_Pressed, this, &APlayerInputHandler_8a3b7c9d::Fire);
	}
}

// Movement functions
void APlayerInputHandler_8a3b7c9d::MoveForward(float Value)
{
	MoveForwardValue = Value;
	// Add movement logic here
	// Example: AddMovementInput(GetActorForwardVector(), Value);
}

void APlayerInputHandler_8a3b7c9d::MoveRight(float Value)
{
	MoveRightValue = Value;
	// Add movement logic here
	// Example: AddMovementInput(GetActorRightVector(), Value);
}

// Look functions
void APlayerInputHandler_8a3b7c9d::LookUp(float Value)
{
	// Add look up/down logic here
	AddControllerPitchInput(Value);
}

void APlayerInputHandler_8a3b7c9d::Turn(float Value)
{
	// Add turn logic here
	AddControllerYawInput(Value);
}

// Action functions
void APlayerInputHandler_8a3b7c9d::Jump()
{
	// Add jump logic here
	// Example: GetCharacter()->Jump();
}

void APlayerInputHandler_8a3b7c9d::Fire()
{
	// Add fire logic here
	// Example: Spawn projectile or activate weapon
}