Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B355606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 17:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YM5+PDCi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=U0R22hIh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=svM+ML11nHaSScoct6istf+8BUY+ZNlG5QsRKrCGYJw=; b=YM5+PDCiyPwr0oapbwYC1gi70Z
	P7JNDtZJIOoGntsYTq3S89078VWn47Wta5fdLhXfZI+qQwYRgHKJofMPIuomS4Tl+xCtS5niRpmiY
	mcOFmH6NbETVuKyQufYgmngjnBfuyFI0rOjEDa/M6Sf2iH+BmXl1u6TYpKtQ11rEONbIWyhdhLWNt
	FMGmMuauoN2SZaqfcHy2hm2dr9NQaD+atR8eGqyagJ/mUXdeThGivw6tav11QUDVQq5iTPnCi51sg
	AOFj/1smBxE9Gj8yzuRR4M582TWlv0wmc6x50qCEJAAv7JNnQJmkj1Y6zn0AJ8DHk4JLY4MICBcG5
	Mxv+PBeA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Ip-0000000B9ti-33AV;
	Tue, 22 Dec 2026 17:05:31 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg3Ib-0000000B9kd-0URU
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 17:05:19 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so8565645e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 09:05:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797959115; x=1798563915; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=U0R22hIhWRxfgb8lmwNn8nKJtlwLbQPckferCr6/SpykrPrGdfLwyTL6YxP2kPnl1L
         Vk3aKzzwnRfIySZ13jPqlEPSSsTlEmPhq1lPjw+AOOQArsMHGGm8CRtWBK+p3+uyLanL
         0Za2xGkBvHxZKem/74ZX2E9MZm5P4Qqxy9Yju7jPNBE8we3E2Jmev8OMPHFDokgSBpDg
         QiI3A4CY2/KRpS07LD2J168iEnVhYOMVb6t7g+fFDT18Z72binhu2c4x/VcjYHBzG3Nz
         qjltVxsDPxWrXJTOfZ+uwdEc+I7hpBvjdNjkZII5cyR4lcHBWdpqXEWlthnaazC/5gf9
         DuMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959115; x=1798563915;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlZ/bpHdrYKl2Us8AO2uHlgO65uxRpUm+J4H6wFBykM=;
        b=RLZgRZe92vmNrdzORg/fMiZJkfg6sudJJ3FuJlRUnGbcVJZPihDMSKr8VH0dXOa4eN
         liZrbIWw9N5cas+sQPzSGA877oPwJ1qt7ieM52GfXz/NcA6m1RuMjRT0pdVX6HvP/AkQ
         fygTLJ/1eh5usSMOoSM6xKG7CvvMRsZ37/lYBoesLY6og6AWEWxspHpsA2Dm3aBBzssc
         D67S+V9BE5KuiqJzqNAA2WQKERHxv4Y9vszrcmUNJE0XPx2wOKOHLrBZNIBM7k+3l1Ou
         7jr/vcOkqxLWVl9rQiF7lgUZk2SAe3w3OPfQqnu5t9rkPLqOAlfR+C/ZwvsMy0gIYKlK
         Zh0g==
X-Forwarded-Encrypted: i=1; AL+hErG93RDXGE9oIXLSJE+TJ6XLCiMaXdhex8+e7lKYpuEdMso/ientSZXwk3gs4k/LwAovMFIZfqMoXi77rB2w@lists.infradead.org
X-Gm-Message-State: AB4q+uFE6OF3KZE+thPwiR8ZCDGdEFYgQCIbhlN7zOfOB2KKt0xdXzdg
	KHnUXWnF3E3GJ+JoZSuKnwg7pvNt1d7YleQiWMWnpmJn4l6Duq0rZmpYsIEpFbnwlTk=
X-Gm-Gg: AZFdTZcQVuxbsfiaTTw3J9lu1KrGiyPXL5lbCc30wAn3kwlFHqn66cMNp3pu4EvKm19
	5T9yIxeWEyG+oLRn74lRkjXLYxc585F9QlFiSKpUzC2wpiOqfUeqjMCMPIG7RJ9GPR3LXp3KXCN
	fEybbM16Gumqq8ag1l88N3CfvTbGbnh4c/WhuqNA3O3Rkj3JfTJSiYKpnrjQlhF6Yf04d1OZCxe
	ZzOBshvqAT9G4UKw9/Vsqx4v/iBSLnQLPeqvZtAwdjvFFFiobeji2qjNxcr0CpS3ThbyYMzv0+i
	mgV7Nus1lc2oe8tasNBWJ/zEfd6npqiIq7/8HxrCMOQagHCvPotfvqSE+bDsb8BQ834gb/7oFJ3
	ZOKc3eFIGpcjd4Q/UyhQ+756uDXLeDuS7InTdmeocpAkuQn3xDlzbpfCZX0whYtRVLS1qXbMzK5
	diOEyLvMyV8kFOZYFFfh08OUDgiXsKJ32J4hAhYZ7/xoJDmzzbpuKnv3maeP73+NyWYWbAaNs/w
	lHXZ5azrEXfCZ1CpJBKldVX5XBfh9LIY4MoNnNRxjGySfeW5LgsXS8vChYZJNEMFkx+mh+8Y4GG
	zzjXw60EM7uUJ22R2zr6cGqV050a3mJ4Mymuph6p2PMzZZc=
X-Received: by 2002:a05:600c:8715:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bdcf8be67fmr49938155e9.29.1797959115083;
        Tue, 22 Dec 2026 09:05:15 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm21368686f8f.19.2026.12.22.09.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:05:14 -0800 (PST)
From: Valerio Setti <vsetti@baylibre.com>
Date: Tue, 22 Dec 2026 18:05:05 +0100
Subject: [PATCH v2 2/2] ASoC: meson: audin: extend regmap range to 1KB
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-audin-increase-reg-range-v2-2-b2a3fafd59ba@baylibre.com>
References: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
In-Reply-To: <20261222-audin-increase-reg-range-v2-0-b2a3fafd59ba@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=916; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=WIZu01LMqKvtqbzvEjmOkiZVj8J4zvJWQfD3OQIoYhI=;
 b=owGbwMvMwCV2z3ty7kUrRgbG02pJDNlaa0/8lmSQyrSZfmiCz8GaI9FHMi94bmeq+nU8ftKxh
 ba2143SO0pZGMS4GGTFFFlYpt/7XVCq9tA44WQBzBxWJpAhDFycAjCRVmlGhk3WlvfiNawF7/68
 vDk2wN+KvezgLf40hgWxZ0MWTL90eCnDf9f0prWlhdmfb5/QzXly9pCLk3ByWc3F6nrTBcnqoVV
 rGAE=
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_090517_179089_93C79C89 
X-CRM114-Status: GOOD (  11.60  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Following an offline discussion with Amlogic engineers, it turned out that
AUDIN actually takes the full 1KB range. Extend 'max_register' to match
the full block.

Fixes: c8874647313b ("ASoC: meson: add AUDIN driver")
Reviewed-by: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>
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
