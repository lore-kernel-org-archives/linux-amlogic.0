Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E2E606A682
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 10:58:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VCFgn7it;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LwORZ3RO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4RZfsEdPPp/D6+f2uDraoUQ1AM6wd/kIRhscVByd6BQ=; b=VCFgn7itFvjkS8XEQQicmNQMIP
	iCFvi9LDh2jgVHx/2b/C+kubIVn8TayVOhco4MlTF36hwUeemzRSGJ2aQ94vPehvHgCi0xxWeXc8Q
	/Kanq5Yk/cmFuTf+BtxwTDf/zmIfmyKgRCFiy9GFG5BxWQgY1HiYGANZRzjOVK27TQGbR5dODjKTE
	aHjI57d6rnXLvxpr5RQjLENOj6S6oxdWddbO7t7eKiB9EcyRB7q+JZCgGWPZwL65yd/TURoU3vHBA
	BaPExNPQpdKMRcMJR+T181MiWrxcO2D96ilMPL5uWxAZ3JHTb0JSXyarAdflmVCueGG66DM0UhT30
	mBT0Ov5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirOB-00000005UT7-2ktu;
	Wed, 30 Dec 2026 10:58:39 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirO8-00000005UPp-2lJF
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 10:58:38 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so49082595e9.0
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 02:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798628315; x=1799233115; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=LwORZ3RO2i1fbERdlZbiqawYYhIPYAE4Loa+tE2X557ESXPtLQdzwIkf5IUIeQS2az
         YGwSacazGOaPZcc4rjGb5YtAtlzy0ZuUQT7FnYWJKxpU1f6Yg3lifnvcjn7ZfB7Gw2OM
         96cOCjwF/ej44DNb/sbxzrSsqhZzeKg9GLzJH7NOTa6uDa7eFd+U7k6Q/s/cbIYfLyo2
         O2QUQnXEBdVVoN4k3yQE02OgoN3D0mk3xFEWkuPp9KdgZbJ1zErkiusUEWqoH2/P8Hio
         si2MQmQ3JxgAKfUvhB2PYuQhnEb/4Qh4Bu92GxipqNf94gi6mCIp7n0m8i5d7iB9ng2q
         vkQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798628315; x=1799233115;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqXS04K6MYZXvj1KMBzs7H4fAoHiAbrX6TBXFYknV0E=;
        b=jtV3ZqYEIPpBmWh3fX+MCDepvDppIVheT0HAUu1zRR+QGGFynt2ZhoY9vSAJnWzOs1
         3Wlm0gALbCNESMdZPH8erJStVzpxrB8SwvJAZj8MnZzCtkch/JteqoP9vqByuCS+swfX
         npmNJ94HnrRgFXtz/CifPR5BO22nRfDB45AnOYuB/rr7ZhN2YUVIpK9B5eWSssuzAeP9
         jDRdo3955dmRWyZQ3A+fSAR77UVHGyv3aelMq3vrsEUskwyow+wBkEzuTNGrA+s+v9MM
         g+qVpviwclCqApScgy2/IcgSNYheSO+StjZKPZ1ZDUWRlvTkxt1FIZvphut1eiqL+G4R
         yU0g==
X-Forwarded-Encrypted: i=1; AL+hErGUvQ3HlMjCTH4vHZnp7tfUnCatRJXHoPFZfn5zuFFKKkRLqa29CXVZfcPTK05OKpNdKNFcXDN/vpeHiKk3@lists.infradead.org
X-Gm-Message-State: AB4q+uE6n0d6ahr4dkZwCzPSCwMQqQ2QCIZqSqu/eeicBm2mylFPeNlz
	2SrhThMhaC2xWzpK11jBgoAj2wS9ImpGL0CK+JIFyEFVYsmhaxMdR14t
X-Gm-Gg: AZFdTZcdK7aMRqsUKlLyPR3hxYQ8u3mqhTm23yzgLSBq7/ifm039BIBDTIKbz8DFFo5
	nGLsoyU/1KlDHvL8ZH9/LcmWul+h23CuS0mpXHmicCNUkt4BZ88MpqkAvkgOH7TBM1UVV0cx4k/
	Ixtdh7F3SjbFSNy12f10lUrsWA+vRW+/H+Rm4+KUN+wOw1Zd2F1SPFnmh5QB/S20oLvU1QBoiSv
	uZyAPtkzhS9LkzjG0Qc7912+hCik+9ZniUh5q5HR0HTtPsQuf3MmmcSc3q6dFjD7ygfcnjME+4t
	xU4HQ1WI5LyRwJq6qsPGXEKF148a1uY6wDTB9P7dy08YfIw8xy7w38XGYDvrnQZMux5+TVSkHlM
	ZE5BKnsNRuVUTXZp35P5fJCeh3rSCXaLpoumoRHPmnBrIFA7PCHaQ5x2zCevV6N/cdAyIo/Gqxr
	+MrbuRgxDjQRa0ZHbrdW+rrIrb07NHMcsxD9U0PQtkHrjaagUl6X64gN5sXGKDUpi5BbZfHBNGI
	weILBSi3kNol46KI5WfhkFlfRM019BB42q8m11XhwA+oOU5mjfxRLLchRD5dHvuaUiaxv9OoC1c
	bh1u1IufS4x769Bn/A5VV6jheDan7ZC71TttvTsGHU/HLsgEa28vxr44jrfSSpEXj7M=
X-Received: by 2002:a05:600c:3e8c:b0:4bd:a0a3:4dac with SMTP id 5b1f17b1804b1-4bdcf8ccb48mr388917185e9.21.1798628314533;
        Wed, 30 Dec 2026 02:58:34 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm853258175e9.12.2026.12.30.02.58.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:58:33 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v2] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Wed, 30 Dec 2026 11:58:29 +0100
Message-ID: <20261230105829.318644-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229194249.270488-1-jnieto.alaber@gmail.com>
References: <20261229194249.270488-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_025836_718692_1CEC2E62 
X-CRM114-Status: GOOD (  10.79  )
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

The Khadas VIM3 wires the Realtek RTL8211F Ethernet PHY interrupt to
GPIOZ_14.  Mark the PHY as a wakeup source so the PHY driver registers
that interrupt as a wake IRQ and the board can wake from suspend-to-idle
on a Wake-on-LAN magic packet.

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
Changes in v2:
- Drop the inaccurate comparison with other Amlogic boards: they set
  wakeup-source on their RTC, not on the Ethernet PHY.

 arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
index 73aa6b5a5de7..86c2a2e88ced 100644
--- a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
@@ -298,6 +298,7 @@ external_phy: ethernet-phy@0 {
 		interrupt-parent = <&gpio_intc>;
 		/* MAC_INTR on GPIOZ_14 */
 		interrupts = <26 IRQ_TYPE_LEVEL_LOW>;
+		wakeup-source;
 	};
 };
 
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
