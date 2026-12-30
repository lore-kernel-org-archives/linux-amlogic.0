Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B328A606A6AD
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 08:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=my0bXYxI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kV6KEhMm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=1wOUdF5wmVcwjpq8j6LzyCMyCCfs2GPMZwjhLE0J4iM=; b=my0bXYxIcmAwvmc5TVDcwd1fP0
	03j0a+RKhudrgcTdkcZR36fLBS/7vTMU+gSI6xaja7HUEobbYFVrzHD9f/rSYIhTuhXs6b8FIGPWX
	N+b3eUqExBwYSuy4wo6dYlz9nc0RdUKHgLt9VIj5QEfgSBBDqfGY2g84uODZRLB39OBDPQDtc6lYj
	73bJg3497wEcCZ3CvFhaSpYoTRSSQIvHMvAZIA7X242wjKyGx2nT6C1SKbdgOx/AizXX2kKoembMS
	FwUTCgGt3v4kRtjM7Iw72krTTzbD+rzjPzaEfxws4A1naPrXqFHJDr2BK7zzTj//12wo8hPZSxKHd
	JQfxpBVg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyI-00000005CA4-3Dkw;
	Wed, 30 Dec 2026 08:23:46 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioyG-00000005C8v-27H5
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 08:23:45 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so3324484f8f.1
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 00:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798619022; x=1799223822; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=kV6KEhMmcUwib69RFI0nuMiN7cxfX8gL2KYdbbueIdR63fYz3JX7hp5R8CDJITG6Ad
         9SGk9IoOVS3D9Zz7IyveCgyRPeXHA59ogd3PktVDxt0/JvtHv6B9kXKgG9IDZJoZf9Fa
         9fskNJ8M0AqC/YE/xPSthJwboxEUYsRK3t81TKj1WKq6C6BdL3ghcaaqs1VthJuQ7FcW
         1Sl/TOyzE8F7bXfi3Fa4T9Ud5FyxuWheLwcwc85jYDmpFcK+x0E2iDx+Qh5m93O1l3vj
         gCCzzrIemw7KHO2Tjd9N1BG51jOtZhlQpKGLJeftbjLsDuLqFG3s5dWR7LiLVoRAykW2
         cv0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798619022; x=1799223822;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WEEeqoBxAgsEDIrPxwr4mg5smmUZM54haIkSmUgv72Y=;
        b=ytyDMTgBWUGHN+6MquDpxkL9c+TiVIogH+DegvfcjUFZ/9R8wwBeRBgIJWWZ9lsL6z
         SpjjeBmzjK7eAIppeRAgBlg8bvdppVyohSUJ3oU8mZo+xJVs6sjxtF+sNATrXk2sH7yG
         0h+DmaLp+cLgAeH8UgI0uSkoV8Y0QoIY00TxrXkggQihK+ieaxWaR0iUWyZzYHdtJFmW
         5IrvZAivWbb5bjRwKXPpguGlcCzmk7rPRzxL2/9+vIHAYhhwv5Hbgwz0/PFmoJaVHYzb
         Ea+kATo/aNryOy8zVQjJ43dXipSgeT4OJRk6NunMMohX34V1hVn1rjZKRtRX1CsHihsO
         H9gg==
X-Forwarded-Encrypted: i=1; AL+hErESVpk0TFoaFpUSmlP6g4iWGCFsICnxqIhJuoT600FC+u2vO+1uJpjy89a40IyjbLaHfH7ovdNFgrxQ2lXY@lists.infradead.org
X-Gm-Message-State: AB4q+uH8Age9KZAhkvnaJ08KHhjyaGHZ/a8WdDfDpZ81TGknhe97JZhW
	BtEG6MrWENeEzlZEIx09HkugE6UU7mC2cqneJqRCAfrgM9eRUAgYaTMN
X-Gm-Gg: AZFdTZez/ueoKeRjg+2tImKsaxmNi5fsk4YVkJWbb4+/FIVrcZH7xLRtEsBJBiMsVVd
	Nm5CuI9VBEdsXXePXcFf6OSdfGx/lCz7FcZVtow9i0cv5Xq3nLDyqHsTiTBbQYAV7E+Xyp/cDvY
	PHw/FXjw24nxFN4dF7ZxOGNu8YwaHjrokXHHXTvENPaQI/kSBejrtkHjlLmh1WHSpsffbW06apn
	acnFUw58/1UDraf387gKP9GkZhZ9eOUCqskjg8eOPlUEU7pAqnyrjigJ5Ri6Lp4/k/6OrT+rNkU
	WagB5Lmo7i5Pib16J9vYcA4N27ESlok04o73C0QF3BfCVkuo5QYRJFerp7jLhIUWmgY0Y/HlY03
	lJo3V5uGZjmdueXPDnX22L2kusPRSC92cYX+l4XEoETYQvW/NAoBACHV34wtXq+0nc6C0d5lupE
	FQPBnOSK7PsRb2fuG7+ptz3bur9xpgZlPcVnRdWylCpN7zB6Cj5rC8QCZ62uZHmTnIbZ0c5PM3d
	qDDtyeyrVBDy6D8TjTBJeqsQST3p7LXUNwv4M8dr+Ta10rm96j7z4nxExwhRlDv+6k3F76K8m62
	bHDpyny2KyXCNWoqBLnqftHyJYrnX53TaDF2O2A41Sxq4EVP
X-Received: by 2002:a05:6000:220e:b0:4e9:3ada:a5dd with SMTP id ffacd0b85a97d-4effe8bb430mr42328456f8f.10.1798619022296;
        Wed, 30 Dec 2026 00:23:42 -0800 (PST)
Received: from [127.0.1.1] ([79.117.201.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm73305677f8f.40.2026.12.30.00.23.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 00:23:41 -0800 (PST)
From: Josema <jomadeto@gmail.com>
Subject: [PATCH v5 0/3] Add Magicsee C400 Plus support: vendor prefix,
 board binding and DTS
Date: Wed, 30 Dec 2026 09:23:27 +0100
Message-Id: <20261230-magicsee-c400-plus-v5-0-6e6472dd33ee@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCQAxG4auUrA1kohX0KuJiOvNbI1rLpBWh9
 O6OuvwW7y3kKAanY7NQwcvcnkNFu2koXePQgy1Xk4rug26FH7G35ACnnQiP99m5PXQ5xKDQLFT
 DseBi79/0dP7b5+6GNH1PtK4fnJ7gy3YAAAA=
X-Change-ID: 20261230-magicsee-c400-plus-59bd1a12e2d0
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Josema <jomadeto@gmail.com>
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_002344_573912_7A164079 
X-CRM114-Status: UNSURE (   9.00  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series adds support for the Magicsee C400 Plus, an Amlogic S912
(GXM) based TV box. It includes:
- a new vendor prefix entry for Magicsee
- the board compatible in amlogic.yaml
- the device tree source for the board

The DTS has been tested on a physical device: Wi-Fi, Bluetooth,
Ethernet, GPU (Panfrost) and SD card detection all work.

Signed-off-by: Josema <jomadeto@gmail.com>
---
Josema (3):
      dt-bindings: vendor-prefixes: add Magicsee
      dt-bindings: arm: amlogic: add Magicsee C400 Plus
      arm64: dts: amlogic: add Magicsee C400 Plus

 Documentation/devicetree/bindings/arm/amlogic.yaml |  1 +
 .../devicetree/bindings/vendor-prefixes.yaml       |  2 ++
 arch/arm64/boot/dts/amlogic/Makefile               |  1 +
 .../dts/amlogic/meson-gxm-magicsee-c400-plus.dts   | 40 ++++++++++++++++++++++
 4 files changed, 44 insertions(+)
---
base-commit: 706f2c822c2e65b77d2be43618f8ad38e89ae495
change-id: 20261230-magicsee-c400-plus-59bd1a12e2d0

Best regards,
--  
Josema <jomadeto@gmail.com>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
