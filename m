Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025D5606A68C
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:40:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3reRhQOu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hKkb8JRnMBYxBgwYXTn7xF4+/PpIfrv+jka7CJQ/ga0=; b=3reRhQOuyVatC/iX/r98NAtK1X
	fyPf32r5l0vhslI2EBsfA3FhZBnRJjw+WKon4Q5bD4yhg8ty9wVrOWTKbsFr0VM3AAaInZukrs9Ei
	yRO/mIN8MtGsiaAsRLRnzJu7j6UMwtoKw3WC+UtIwDa2M/MXCixS/niGWJW0I85gUTCbQr9nhzm2K
	/vUfqM5g+LeVG+mTa7vxn2Mnh4z+zA87jljQGJc3zPLirEtQ87ncYYKE61FSNswyQfs06CDsUyElN
	wTAeEopWESV2Ptp8E88EmoAezPI07JDzuuTuOwJtD0Y6LUCSCJglG42HLo9TWUrQVisFqqi3f9Olt
	OI/gWXyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCU-0000000BjQG-2Eef;
	Tue, 15 Dec 2026 22:40:50 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCJ-0000000BjID-3nnR
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:42 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so320987f8f.1
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:40:39 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374438; x=1797979238;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zUW+yQx4+Z93WpgTA4WelE9EjCnf0/xUaw+0esBVAII=;
        b=AKHgc+0mUmkOIxrjZRwXLSdKvzvU0InR2fskayUtjWPx8G5QLg6UfpCcBqEWsad8YM
         bSXc9aG1qMhK69Lk4ysmHQK/sMiqDuNG3v2x8lIKrfDKZeIYWEp9FEMkhi3gVoaQ5jRc
         A4CuVH93AlJP9XhM6bD/U3aOdgXjWliX4mjNfdmwoavBUNdTDW+zoYwZjiIZeyZE0moR
         6IEgfUBwCblnBz1/kyCk9yAjitCBbaue8803300enVUlJKmSpShDxhUszLK2ZqlR3UtV
         SozidEzFxtkzJpyipoRIQNJdAqox8ljHC4WXTpBpVx+1eOkbo3yZdk8EnUk+i9v5dftW
         M3DQ==
X-Forwarded-Encrypted: i=1; AL+hErGGS2/zSPUSEUkhtRfGfyjUk1nRJrwHUN3dZSSONoNH4Q2MsCFqADXEMZDfk5enraG85pgyH7gyActQavt7@lists.infradead.org
X-Gm-Message-State: AB4q+uEWAJCgzqcit68mBLSyRKO7BLxHbziCXTPTs3hw+eEpTT90eV8W
	cgi4k7xP9ysKPNBvFKBGHs7mgVAWGsbgObZ4JRBbE9iPQDaAzbTFWCzS
X-Gm-Gg: AZFdTZeJ35Z2R5dcCb4lF5N55z8ADaXCti58LJLg3gJkOh3cQLrBPgozlCmvU8kiRxk
	pg3VRrP9aXwNLsVkG+LbH4BclZabUlH61+EpWfWo9CXbOrYMRoFNbXJPgS87HxfBXaTBs52+mLs
	Dwza4V1v4qDWnmZibgTvaT6TVBNVo8j0Dt9BdE4oZJOYoN4qcRuRQjjE3kLP1ijtyOw1X78f1G8
	0yRcSuq9C9Igy7eV9tY7T1TD+a4ryEHAdMInHk2VyVyN+DzBEen8c88YUl1KD2iY74oyfOZWnQm
	3pvTzAPQQ35GChRzXksJCJLfqV8gfEfjs1m9hOaZcOyByqP2ZWRsftgOuu/mDf249e2L7b5551+
	BYew7ttwtk47Y3zCW3lYV700mhIH8Y3fg+wg7u7VzTcEbRrFLQYVQKWifjdOF2AzXqppB14UiS9
	gefRk/PfH5KcgZKnf0xqlbwClIPhYNlpVY8FTkXr4oeBqnD76LSIzBSZDw7Gkdub+6ZsVUNtks+
	ijfFaZ+aEXUHGVaKJJPe4pXb7wO/DBgsKMaflhRWZBCJmNstY34Mt1RHXswIeSlbHx2Vw42PkAJ
	8crmwtrwVKOtlEIsJj8P0iTy9C8FZA5zKGkeBv2ufjMWGCiUgizcrnLkZdsScWTpq05XAxybvvL
	MUV+q1d1oHOccf4h8rYvkhjSO
X-Received: by 2002:a05:6000:41d3:b0:4c4:64b0:9379 with SMTP id ffacd0b85a97d-4ea801f2845mr566282f8f.57.1797374437927;
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:37 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 1/5] arm64: dts: amlogic: t7: khadas-vim4: describe the eMMC reset line
Date: Tue, 15 Dec 2026 22:40:27 +0000
Message-ID: <20261215224031.292008-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144039_951435_B55007C0 
X-CRM114-Status: GOOD (  10.98  )
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The eMMC reset pin is wired to GPIOB_9 through a 0 ohm resistor, but
the device tree does not mention it, so Linux never resets the chip. It
takes the card in whatever state the bootloader or the previous kernel
left it in, which is what a warm reboot or a crashed kernel hands over.

Every other Amlogic board with an eMMC describes this line through
mmc-pwrseq-emmc, which pulses it before the card is initialised. Do the
same here.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts      | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..124692c6914c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -53,6 +53,11 @@ dc_in: regulator-dc-in {
 		regulator-always-on;
 	};
 
+	emmc_pwrseq: emmc-pwrseq {
+		compatible = "mmc-pwrseq-emmc";
+		reset-gpios = <&gpio GPIOB_9 GPIO_ACTIVE_LOW>;
+	};
+
 	pwm-leds {
 		compatible = "pwm-leds";
 
@@ -463,6 +468,7 @@ &sd_emmc_c {
 	no-sdio;
 	no-sd;
 
+	mmc-pwrseq = <&emmc_pwrseq>;
 	power-domains = <&pwrc PWRC_T7_EMMC_ID>;
 
 	vmmc-supply = <&vddio_3v3>;
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
