#pragma once

#include "CoreMinimal.h"
#include "GameFramework/PlayerController.h"
#include "PlayerInputHandler_7f3b1a9d.generated.h"

/**
 * APlayerInputHandler - Handles player input for the game
 */
UCLASS()
class APlayerInputHandler : public APlayerController
{
    GENERATED_BODY()

public:
    APlayerInputHandler();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

public:
    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupInputComponent() override;

    // Movement functions
    void MoveForward(float Value);
    void MoveRight(float Value);

    // Look functions
    void TurnAtRate(float Rate);
    void LookUpAtRate(float Rate);

    // Action functions
    void Jump();
    void Fire();

private:
    // Input mapping context
    class UInputMappingContext* InputMappingContext;

    // Input action references
    class UInputAction* MoveForwardAction;
    class UInputAction* MoveRightAction;
    class UInputAction* JumpAction;
    class UInputAction* FireAction;

    // Variables to store input values
    float CurrentForwardValue;
    float CurrentRightwardValue;

    // Rate of turn for looking
    float TurnRate;
    float LookUpRate;
};