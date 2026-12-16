Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DACD4606A321
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 11:16:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AJgjuoPU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IU9PcMbR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2vUl95BP4SCKGePu4NdgagDY1d0XeyP0fr2Z204LFY0=; b=AJgjuoPUtRi8gp791CbcOCYpB6
	8o4ODwXG+xNQtZ3ruyGqh0iRDfEwzNxQrMfVgnFonFSNpHSvhLgaLcoBoTPmSoNlP370NdngcEv0W
	2qswKvcLcySoG0v1RlRuyweEecFb3bKyISr1KybpiDL4NSq4sc32R2p3QIoPTYTuvfSCQDXrCffk2
	uhGD5xNFC2jPVPIsOfFIRjljo/FsUioZYBpyO0rAhBFn3/fMviWLRHw+2V8iveqZCck0Ml2MBgV57
	zZIwy6BYO5pho6oJQsnTq/ecqMYHgt8xN1vAsctrVupPA44hdSYHokQDlKRpN1AcyAoVx8y4W27Q9
	PXWwyNeg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdn03-0000000DWsy-0Kwe;
	Wed, 16 Dec 2026 11:16:47 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdmzw-0000000DWfI-2fcd
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 11:16:42 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso1281392f8f.0
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 03:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797419798; x=1798024598; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=IU9PcMbR4q287V/nIylVUqNZpxpaEegPtl9Cmsowx3ZNnxIvoiFakqbHG8y6Ykky/S
         OJj3aRyJLVSVXpACCr9s5TI6FQ3E3jWXYwswkjFlHYjcITgfwTCGgErbUNNy6QYq/In5
         KCd6CPPn7GvhKq0nIyhZk53SXKWf4pUb8d4fGItqwb3O532kMeUMlb6s3JrKNEP+LBVL
         6cOxjkNGmRyCi68wx4ufm1tJbLDgd7W0A0rlwvRqqPDpaliU3bz6C4SQyLHmqkD+aAfk
         y5ggeZ7B7CAkmYZMJwAXUle9C5/8VQ/FAm51AAFObZAMQiyf12adok+SZUb6hTTgX4qk
         Wykw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797419798; x=1798024598;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iqaHzaexDEn7uu1cbhh2B4R0XJu70vLuGaaQU59tnXw=;
        b=Wje48vBp30mz+Hmyf6ZTk+1Av2qb27q1qWF8VbQDJ9BfZb378KF17T0qJkI3UruBgv
         vtbripEGVe2A/Mj2o6hKYT6hu6kryDlr4hf4OehVdb7fJYI3fx5vNToB5+YUQPUAwyh+
         +9LLEAMS8rbipd05RbM8H5cYxqXy6W30bJKgjqaI9+9yhZZTjYWWeH/B8GJ56kVxBK8w
         OXY/Ak/mX5i509xkErj2FuNmScLVkw+AOHIzL+phXVRCz14LqECBM3iKVlf4XFwelbUj
         Z+eVJFu53ZS5Oj9UfbTgcFF8NZ23VlUp++VuJYkS2boFSUtxOB7aZTizp46xJz8k4YAF
         dFGA==
X-Forwarded-Encrypted: i=1; AL+hErECzVAC2M6PBNC+LiVs6KbcNBnaROswsJdTsyGhdmX/uCjtltXWSPWYEbjr3o7D4fOfU7iRQhBOdoShgUJe@lists.infradead.org
X-Gm-Message-State: AB4q+uHhDK1wIgJ3n2wiLksnDe/AnxY+yNwbHyAKhZIO7bv/uESRl7Kf
	Z4eg2DeWCp/vFjW5eT6i/N2JgfmnrIqstxVXbQmypM8I/riHrfh9MFA20eE1el1ETTI=
X-Gm-Gg: AZFdTZcEiyYgKnw0OWOkHDBSIsqEphbDNgFHfvLAySnffmn91TvB/dOqSM2JJowDJr3
	75H+sxj3xB6M50NXxvCe9n+PEu/FEkSDPMfYtNLwN+zWAWjMzVk2Kh2sUuZznR6pn4TYDzCb8iG
	ibIXaDMF2bePdrL2U3CzkjD75HXPgzYzqY/RXeHzW+6LkiMIQEiLPoG2zQIVwtncXdy09aaoPTb
	G5ZOMT1mjc58pmobLvgOl7AlnD0CxFheOlu+mfYV/RQPMqrinZ3oBLgEedg7KYBli8EpCliYu04
	9Hq+ZcXlahOekOllNQOXvHvuZ+gRGXk/sxBNjL+pR8F4W9Spc7rOmJ56px8W5yfQP5kL9GCqq0U
	IU0PP1QvjhBhAF6JGkD2hiLxTXtF7jB8JSmgMUt/t5dEJcqgRvqYeDdJRMOEG3LFYHqvFG4B0hw
	bhUpTwSH1ZF2odnh8kOLWBfNKH+tmM4iw0GLsJpolO5ivhjKYETlHcJwSAqEmFGsJcqtWP5bEN+
	wNiBks+tY7d+F2RPm3hhNmant3b7TsCw/03SnMjn8ZnIhHNGdfThlRACPkKqGQj5scGI2FBaGTt
	c9KOckA5EPQlTCz5mR/IbjSuVWZ9HbopG6i4D7xP/XVIbQgi
X-Received: by 2002:a5d:64c4:0:b0:49c:192f:cf20 with SMTP id ffacd0b85a97d-4ea7a791e04mr3275780f8f.6.1797419798538;
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7fdsm5015937f8f.30.2026.12.16.03.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:16:38 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Wed, 16 Dec 2026 12:16:25 +0100
Subject: [PATCH v6 7/7] arm64: dts: amlogic: gx: add AUDIN node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-audin-v6-7-8589dad916ff@baylibre.com>
References: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
In-Reply-To: <20261216-audin-v6-0-8589dad916ff@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3120; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=X7Zh74NXo3niJ8L4QUD72uqNubbsMRjqTfQmienAoyY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlKxTw7qt+cEIxyNV1pF2B2eu3bDXtFZth/Oy9mGVqve
 Xr3gxjbjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEyES4Hhf+idK/Jfc3lmvj+l
 ZlbDIZWXX2j2eFb5BY2zIoISXV5KBowM21x5Fjy9ustKJnVRotkapVTlc0YtoXw90z2v77VwcbF
 hAgA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_031640_729853_5073DC9E 
X-CRM114-Status: UNSURE (   9.77  )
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

AUDIN provides audio input support to Amlogic GXBB/GXL SoCs.

What's missing after this to get capture support working is to connect a
capture capable codec to the SoC. For example to test these changes an
NXP SGTL5000 chip has been connected to an OdroidC2 (GXBB) board using a
custom hat board.

The following additions/overlay are required on top of
'amlogic/meson-gxbb-odroidc2.dts' to make that hat board to work:

    #include <dt-bindings/sound/meson-audin.h>

    &sound {
            audio-routing = "AUDIN I2S Formatter", "AIU I2S Encoder Capture";

            dai-link-1 {
                    codec-1 {
                            sound-dai = <&sgtl5000>;
                    };
            };

            dai-link-3 {
                    sound-dai = <&audin AUDIN_FIFO_0>;
            };
    };

    &audin {
            status = "okay";
    };

Then, from userspace:

    $ amixer sset 'AUDIN FIFO0 SRC SEL' 'I2S'
    $ arecord -l  # find the "FIFO Capture" device
    $ arecord -D hw:0,<N> -f S16_LE -r 48000 -c 2 /tmp/in.wav

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-gx.dtsi   | 9 +++++++++
 arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi | 5 +++++
 arch/arm64/boot/dts/amlogic/meson-gxl.dtsi  | 6 ++++++
 3 files changed, 20 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
index c1d8e81d95cb..76ce1a561ab8 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gx.dtsi
@@ -436,6 +436,15 @@ watchdog@98d0 {
 				reg = <0x0 0x098d0 0x0 0x10>;
 				clocks = <&xtal>;
 			};
+
+			audin: audio-controller@a000 {
+				compatible = "amlogic,gxbb-audin";
+				reg = <0x0 0xa000 0x0 0x400>;
+				interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
+				sound-name-prefix = "AUDIN";
+				#sound-dai-cells = <1>;
+				status = "disabled";
+			};
 		};
 
 		gic: interrupt-controller@c4301000 {
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
index 5c2fe9dc4f80..4dee8ac71dae 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxbb.dtsi
@@ -84,6 +84,11 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &aobus {
 	pinctrl_aobus: pinctrl@14 {
 		compatible = "amlogic,meson-gxbb-aobus-pinctrl";
diff --git a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
index f257fe3860f7..5b7c1addd30e 100644
--- a/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-gxl.dtsi
@@ -100,6 +100,12 @@ &aiu {
 	resets = <&reset RESET_AIU>;
 };
 
+&audin {
+	compatible = "amlogic,gxl-audin", "amlogic,gxbb-audin";
+	clocks = <&clkc CLKID_I2S_SPDIF>;
+	resets = <&reset RESET_AUDIN>;
+};
+
 &apb {
 	usb2_phy0: phy@78000 {
 		compatible = "amlogic,meson-gxl-usb2-phy";

-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
