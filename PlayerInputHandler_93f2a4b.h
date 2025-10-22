// PlayerInputHandler.h - Unreal Engine Player Input Handler Class
#pragma once

#include "CoreMinimal.h"
#include "GameFramework/Character.h"
#include "PlayerInputHandler_93f2a4b.generated.h"

UCLASS()
class APlayerInputHandler_93f2a4b : public ACharacter
{
    GENERATED_BODY()

public:
    // Constructor
    APlayerInputHandler_93f2a4b();

protected:
    // Called when the game starts or when spawned
    virtual void BeginPlay() override;

public:
    // Called every frame
    virtual void Tick(float DeltaTime) override;

    // Called to bind functionality to input
    virtual void SetupPlayerInputComponent(class UInputComponent* PlayerInputComponent) override;

    // Movement functions
    UFUNCTION()
    void MoveForward(float Value);

    UFUNCTION()
    void MoveRight(float Value);

    // Action functions
    UFUNCTION()
    void Jump();

    UFUNCTION()
    void Fire();
};