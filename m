Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3EA0606A32F
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 10:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u5T10FLm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=EPA86tcg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ct0xoFuaEWIYvyRh91cJboVmtnVODjUNssa92wmh9wk=; b=u5T10FLmx/1Q6k7GHMp3dNfKEz
	0j9EV09qLht1acdc32NsbRCCXMejGn/kMBIBFjoL9iD1ik4GyMga7lKsAbI4E4YR6m0aqtoqxv3DX
	Lus5TBRT1na0mJXt4BlzXRHJwuY80fhCpT6t2AdXUfDMZ+RwaijslB/8NgQ/9xHQ+6I5eAMQC9QP8
	1VqNeVlYYnpbOWWHL7y5eTsD71ThZjhThTK6l5TB/a7EFj+2IMQeJPy/jrNyH5M1vcFCmFu2dDO13
	unZZy2sHXbWG+boNDmIPiH8MY4jVxSQs2iuTO79APERXqPgxs+vrYD57phhf+frUDuZ9lmFSV6uHX
	hQECS37Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe977-0000000GTh7-1YFU;
	Thu, 17 Dec 2026 10:53:33 +0000
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96q-0000000GTVv-1cYr
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 10:53:18 +0000
Received: by mail-wr1-x42c.google.com with SMTP id ffacd0b85a97d-4a42b34e930so460288f8f.2
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 02:53:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504794; x=1798109594; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=EPA86tcgD6RVSXMVWquJ7Nvp/WK4xw2d25cVcUadDOOtAlOblbm/Y953Tw4Mv1jGwK
         vq+teHU4QmBoWnVW8yO9Oouxa5UygxJjeP+r92LvI4mUFjpVFMlCiG4azlwm1BMqZ9TA
         59BKwq67MOmLOAizoBVZm/xmfVoZGeH9FDjKuN7XH8LPIpR541tQPr1e0SzYwI9phyX4
         m8nAavNcP+CnreYhYQBFzStpken6I0YGMHoyp86acyZU33rsGIGat2jJI1af+EO1CtqM
         KnRcQA/od3aJM34ONIr1TSXiDnN+QRG2ByOtizOt9CQwehdBcCEgQ2AAduFihVga2/dZ
         9CXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504794; x=1798109594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLdkdnleVecpYtM2thCUeZLceYlXS+NH+CoNFtXEGf0=;
        b=2cPcGhlTb9UHQ34zbJA30gO5GLtskd7g3tbTWYuCw0MqDkQ8XnuL6wkVgahgUREays
         qPgcse0KAHXd7Xxm5kGeTKt4gbbhd+4bKulpPYV6YzVhja1T3B3EjNVz3eP+xPuDqVgg
         VvyNtcuwTKpzBRuvxHWiHsxiXTlJVZoLc552GrNoZjnN2eXe3eWXho8eLjKZkB0BO9et
         6PZ+Pe2JO8sV59Y6aoQLAAuX8aQ4x+Jo91PmTSajdljfjO6kUDONeu3NMkgCHsC8v7iz
         8OqQO8lnV/p4IXtByaifxfgC7UQhQqR8Agh79dM8PIQPT2S1tKRS7G0p7hrvNw9cH4jE
         3sWg==
X-Forwarded-Encrypted: i=1; AL+hErF+PnPpLr19+GF4ERS7aZm0R4wxGPqer04LNrbR6o2otlt3mwBNhZ1FvCWaH7ol3vVNEdMu+JM9RMbSVAUO@lists.infradead.org
X-Gm-Message-State: AB4q+uFNZd0CRzQ18fIKCZq7lQplSvzU5pfOcQaeal932teD9yEN5dFa
	VDQjlsbofFX0CRDsYHvogy2a5tmpaQF7SMPaWQZBDLrRhV58x2i0yf09V7m58uV5z/8=
X-Gm-Gg: AZFdTZcn7Mq/ZwcSRoF4Wn2F98MbzwNN4UzkW/sloKXTzX+DxozVlxDoHAOJMSzF3RL
	5aXrKyzBidjq7F6g6LTllWP89Bi8W1toVjnaezJzChVD6Mp5vqJTL5s9SsJm+f2h1+K+f77hGIc
	kCih8Ugde2fA92JKYCOGwuhkF8nKF//4dFsiFnLXq1WCWupw0iZA38ClZn+34VVTPykKSEJqwb1
	lmSXDLjOAjBfQYl3s8xROVWtgNkeuMvIT4gIbNPVkDX5GlmSv654+Axbwxg7mF8oybHTV5QDKgE
	Mr2mGkGUOdE35BaTPWzq8nKsoYFf6P/d2ejSc9AmF/gsI9ZtODvKt7PxIZQeuEJaDZxobRvNct9
	MGLFjyeXBaU3IJv7tM7TlFHZSn/c3uTLaoxIQRRyTbpbi+z2mYRxDKkZotBCiLATcf6VJYeEqt2
	xQZg3/H0ULxYOYgXahYL9D8xoU1x42GhHPa41HcwXNYktU9/K4NFnYiu+nYTDtsqvFtzBY53sAu
	3yWVzv9F2CoTfhqMz0FjMw1HUPGO1Wzt6kRAL47Z+krHmixDiX/+GJjesonwLN0RdXtlbex8BuS
	QoIwLKPJQYhhTYQbIJZWjtfst/U4rVN7HWS2PLofoCXejEpD4jTE8So+0BBIbGkSnwfU
X-Received: by 2002:a05:6000:2c0a:b0:4a6:4ac6:d952 with SMTP id ffacd0b85a97d-4ec1e238423mr2354407f8f.31.1797504794440;
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 11:53:05 +0100
Subject: [PATCH 1/2] ASoC: dt-bindings: amlogic,gxbb-audin: extend register
 range to 1KB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-audin-increase-reg-range-v1-1-701446172a8a@baylibre.com>
References: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
In-Reply-To: <20261217-audin-increase-reg-range-v1-0-701446172a8a@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 Valerio Setti <vsetti@baylibre.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1038; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=fUOxrEju68ZW5VzAyVZ5ApB+7GsiXErJ+OdAJC5VeWY=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNnK+yV8p71yttJbOmPm3N4Sy/KNNULtxuZRWts/u8vcW
 b5masemjlIWBjEuBlkxRRaW6fd+F5SqPTROOFkAM4eVCWQIAxenAEzkkjMjw+qvr3UzWWfIv/FY
 t129rK2EXVq+wY97JYeZ7sXWxICkNwz/1F5uDdm374Sj0prcNz3Ljjax9ggeSmJoevPkiK7ZzOP
 6XAA=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025317_125717_5443A62E 
X-CRM114-Status: UNSURE (   9.74  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Update the example
accordingly.

Fixes: 7894dc80c49c ("ASoC: dt-bindings: add amlogic,gxbb-audin")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
index 4df4796623ed..e0045f6566a2 100644
--- a/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
+++ b/Documentation/devicetree/bindings/sound/amlogic,gxbb-audin.yaml
@@ -60,7 +60,7 @@ examples:
 
     audio-controller@a000 {
       compatible = "amlogic,gxbb-audin";
-      reg = <0xa000 0x148>;
+      reg = <0xa000 0x400>;
       resets = <&reset RESET_AUDIN>;
       interrupts = <GIC_SPI 7 IRQ_TYPE_EDGE_RISING>;
       sound-name-prefix = "AUDIN";

-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
