Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBAA3606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 10:53:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=S8tB9VQQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=PP2YQlum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nbhuUYIzpQ7ib1f6C504wZXKVNKquKxOUD8pnXktPwo=; b=S8tB9VQQaQ6pxpDY9Q+SZS9JZw
	m7E8PRV363oKWUOnL5RRpg2pHc7MWnbF2bl7cTUL8NLtcjfMMREPQMkFKVixyOGPuvN+LZb6rKzyD
	ECiWpMQGX+fCPY2vAHqr+6fTdxyhaq4dSoRmxFgL1msIjF/zs6pDTHEd1qq55hH1cJOmEV7bDNGHh
	GhEN1l3lWMGDfc/N9KUozrThL5GnS9acDDg1Gx/a1pdETxGMbO1Y4cHulsTZqT23wljSuvfLqpkTH
	X/B6XZfUIwZUJMB0RxpP9hVYa5fwrELN6+ikR9ExILv81jPvGQy+PSMSmrWTT/Zs/DgmdqVPQv5nw
	3trflxmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe97L-0000000GTrV-21DF;
	Thu, 17 Dec 2026 10:53:47 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe96r-0000000GTWy-1SN3
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 10:53:18 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4ec721089f9so254344f8f.1
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 02:53:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797504795; x=1798109595; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
        b=PP2YQlumb4z+24f0SFqDYH+QuBuDYz1CSCeo783urZFyWiIbjg4hyiu7XLdodZma7A
         dRLHgjIVvik4faLwlb4k+foBLuEmq3H1LFfyALhCsyeoKtcyW4QyCEhFZGB0ge/HJZO1
         XGQcCke4RT0198HDMsaP36aaOC4WeDa/ljjEy+aX5Jz+MpnhcSHmVIyi8Ad2MwOwapMV
         5eJZPxUBk4ImqlgNyt2fbAcpmz5UeX397CLbHG+6eF0Ddvawde8y4IWAZ9rAAeNN0XCF
         UH789mDG9f9rmsb/EDd4BLtbx4dJvHx/mpoHzNFXSRjwunMw16d8Z05IJtUTs+dvk6Jb
         j6Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504795; x=1798109595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PUq6guSf1vW0N104vzSKDGIDyA/kry5/yXLUcweHSW0=;
        b=2tKQzLucxfqIwK8D0jFYgkBwYzLC4bn0bhnww6+tGr5OFiyBRAMownTu09xfuDfFmI
         9AbzkfbSELfHz7dW9IswCySXvmhO+X1YBgf84ea4y3bd3JGwGkumQuo0/DJLucIjXp0a
         0advwkmvOQeuExpmFdcKSuvSXr8SRRBSOCB4NxDZ6KmeRGMzHiCNO0n6OXJzJs8ckm0q
         LNNChCKCPINT8MuWkyFu1A9nijp1zfl8y9xAQP0FRdxEUC+dmyJpfE6PCsrIKkso01FI
         wBbd6kMijdx28PzqggwXeUEC6PbP1FGYDaaoH6TSv9HvtGwswUJS4ZrLX/ATKejIh//R
         VG/w==
X-Forwarded-Encrypted: i=1; AL+hErGkJngaPI17fblmCKMsOdbW8dKks1HOuUr3hdhx7+Ww+mXkPv15IyyDytEBq8NCMxbvp23InnuBtCvEuhcP@lists.infradead.org
X-Gm-Message-State: AB4q+uFCbs8yMyvHtWysArPMIxvJpZaPz6CyixzfjUOEtlwY+wTp2vDK
	RxbJRtVWP3rKlFRMfq4F5+zsN6SrN4vObSDXoTn0+xLkc0+azQzc6K2z+o1Un99VEio=
X-Gm-Gg: AZFdTZeEeb9f0qPzqpKxaw9mhqJ0NulpTenmiQEOdAgjPSOPn/FlLq7XFHyEDh8trBl
	e1zvkAIL6DCQB0s7tUb2SsRmIMC9/ovarqR1LGmL+VtPR9R5oKIQx5RSFvoJF5ttOOBG4WY7PKV
	JWe2iXT6PWCJrAD/esZrAHr/C8hkk3gE92tUn1mSU6kltXLQB+wtW2skj/ZZmQkm3SUTxPJyteE
	/s3WiC5CJxUELLTRpV3ymr14wpGXxCzF5J9osxDAB9JmGS0WR7IK1Hill24GLZQbVRlGMzORZ6h
	7jK8jLEAaLUQLn+SyogECkV8J9UtZyL8Y64SZm7YtjDHjue2kSlL8uSVr8ni3Mdwcr/KANzNCmO
	daTPOU4dOxazTnzcJcEWggAsqApIZi/6LN59m1kzrlwZ+JFwgs2SrK4TySqT5Du2BR8OAhc4PDv
	aXYO5Wsm8tTgWwQuIixbhMiT7dkeukXZfQyaJm1oOSXI0+2U0qm/0nLZBIkGV03jzbiFhYu2K5K
	+90RDlA4OAlVN/VwPmMzqfGJANs/WG0Hhw4+ZhTsgEP3lQqOcRWMsshAKU/j0uxRpTt9g105Xa9
	QAZNdbZdpbnS8vprHb3eG5eFaaLDzETIwYcKHCnx4a+vaXk=
X-Received: by 2002:a5d:584f:0:b0:4e8:eba7:5058 with SMTP id ffacd0b85a97d-4eb83caac73mr6465376f8f.9.1797504795290;
        Thu, 17 Dec 2026 02:53:15 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c41d11dsm14343606f8f.44.2026.12.17.02.53.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:53:15 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Thu, 17 Dec 2026 11:53:06 +0100
Subject: [PATCH 2/2] ASoC: meson: audin: extend regmap range to 1KB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-audin-increase-reg-range-v1-2-701446172a8a@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=794; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=V9svkmtDyJTnSsALPbwQ0CEJP6wkT2WjfU1nQnajcnE=;
 b=kA0DAAoW3kuTbdE6AQAByyZiAGsjvxigHEUE2wwoUSxO/I+sd5b5CAFahDBZ/SxvHtaUFZYmR
 Yh1BAAWCgAdFiEEBJfe+3B1JuEzYMlw3kuTbdE6AQAFAmsjvxgACgkQ3kuTbdE6AQDHEAEA7oh5
 U9b6qoGEhGvD77bE5gBIWbqC250H1OI2FjWw/JQBAKrldYJeWaGk2TAKEwU9U7GxhyYyr0dZUfb
 EC1V5CeAC
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_025317_446061_CDFFDC63 
X-CRM114-Status: GOOD (  11.19  )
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
AUDIN actually takes the full 1KB range. Extend 'max_register' to match
the full block.

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Signed-off-by: Valerio Setti <vsetti@baylibre.com>
---
 sound/soc/meson/audin.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/meson/audin.c b/sound/soc/meson/audin.c
index 808e7d4fd31a..88532dccd976 100644
--- a/sound/soc/meson/audin.c
+++ b/sound/soc/meson/audin.c
@@ -120,7 +120,7 @@ static const struct regmap_config audin_regmap_cfg = {
 	.reg_bits	= 32,
 	.val_bits	= 32,
 	.reg_stride	= 4,
-	.max_register	= 0x148,
+	.max_register	= 0x3fc,
 };
 
 static int audin_probe(struct platform_device *pdev)

-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
