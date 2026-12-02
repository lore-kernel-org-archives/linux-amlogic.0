Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54D2D606A6A0
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c566rq47;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=S5uv8bIP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cj8u4bL+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=t4xYqd/nR2nRFrKiT0U6jUXVoVVnnx65vb3zDLOq6ww=; b=c566rq47HLEmgH4blcGc+kDGf1
	arsnCfnCTNbvfkiaWVbwfFy+31iM9TfDxDFT8qXyhU7RbFNT3ODwgo82LMWbPreE2yjgM03CZab2e
	6K7YEz46/K0S/fF7IlCYd4rKRPxU2seifgrOXWdw3adKLYgDDuP8D9K6v8ERZD414BCooGqOx6Pam
	7FDDW9kJIX2EGrVPc1B2aZl+mV0YxI52YEeQLqWoCjsMAn2uRyj3aPOch59lYu0UKfSyy4qxJZ/TD
	IG0XwJistzMHvd/N5Rm8rGmqPPIzP0+IrwXdXleXVBZ5Pdo8uO6Dur33/h2ha3NsoIxv7/PzOsZO4
	7jVnartg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIo-0000000B4tT-35oL;
	Wed, 02 Dec 2026 10:11:06 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIk-0000000B4jC-1j4z
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:11:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=; b=S5uv8bIPaRtAMXVRpJuLXlEcOg
	5jltGAAoa3RELYz1OryyD8BCTmNvI6kA/QtDsd+sfZQvUoQ2hB69JkTSZMwKLc54KSxrk8nZ2+kGI
	tplKFLikp83stYfg59qB3a+/fJokJkjwCSpymY8/ih9F3aC/kEdx9TtrDE4Nx8S3Y/kZ4Ol4w62sJ
	ZMj852ZwlAeyozn7zCRIiLCQbNogaR3EeASDVzPzULlYo1Ghxo2PmRjQmkijyB91DB79VV7ES9fN4
	8E6KiGIlNB1ljwU0r16r9ktW2dIDLvdqW14lWEkgeb93oCxJNA6emKeJIMfmCl4mIE862O5c4HwBA
	mALH72lA==;
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIh-00000006agY-0whZ
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:01 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117827515e9.0
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:10:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206257; x=1796811057; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=Cj8u4bL+bK6AoWgb71EPfcDVtOj8K++p4hI7yuk+dHFs5liTyBYFuBiIEzJKABDVzL
         oYLkprsCCPcEhrTnuXdwJKUoUzj5ZLg/7qAPsc1Mjv0Xcm9aRwROm9ARIgtte5ZS2pl6
         j1ZiO/8iEGHxPzeDYaq7Dllnq44uPMPxwSZtTRBA2XL9yn82xykJ7DivtheyqByzMex+
         LqJuJ3yo1MglQScv97XxHrkBNoFFd/3pqipHTfad92CqlRiwzWORDbzDsJEFzN4DofDG
         wCNNxJAHlBwBWovJtdh7kXRvulWfjKqQuEaog2phJWbrsH4e8Ujg/IyngwboHM6BAI57
         2DXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206257; x=1796811057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XZeii/VW214rh0vsKwtrU2Ok4yszGoZRil5bEJfNkjY=;
        b=PPsEFfFr+p9FvgKI1f8SuJhXPNi/UWZhXGU/Q8MaubMZ0Jd7TrODymYgJxcVtVgDRD
         nYPRW3S5EvI5Sgy2x+SapJ8IF+M00CsfvAwtr+xfB6EmgbTSUHum++Y+DL2pZh5A9gxU
         9Woqvz8IZsW3GcR/dFETPIE8S7LZhd2QJ5yLgMKhw+LGAQZwV8sG8UzeORQFwRPoz1TB
         9GFJndMFct1ihpYUv6BcS3/TkjddiyVY1UIhRUn/vCVfvS9nmRbi+L5RCy0uPvYfD504
         jc/q2doAL+VBHqqteZEiIYPsyDmmlVcM+6+nqdPz8j7y35krOQs2cTEnfgSIjW3IRV7f
         x0Qw==
X-Forwarded-Encrypted: i=1; AL+hErHkKJK5dpcSPZqncQMygatgm6JsePlgEn0XU3D6qvj5DyyXAPRbMOuKSniesATz+6V1aCb0zC+jSRg09Kt+@lists.infradead.org
X-Gm-Message-State: APuU4Z+5BlQkZUjalUR+T82ZtiJdtFgB7TXnTRoHOeOdqIjGOGq/lGDg
	guIrcjvH3R7xx2+2NOnEkV0C5drvgJ0h6Tnu3I3Luc302R2qi2OD3gnW
X-Gm-Gg: AZFdTZfRjZn7AlHlq4rKqwYgnh49AR14BnOwBIAUv625xEt8MjHb7lPcZZg309+iq9u
	Haqs8fWCE+NOZqJRQfDC5/Fwk+B2GqNwysO2pTxroc3o0hTYKWi0yXN3lbwFiFxmL4tnC+WpHmT
	LJP4yi45rRpIRIGZcQLETXA6oAkq9gQWpuam/Kf3zMk9UxmhasMjxzkDV3jBK4IFTSj/bqHf+NP
	Auemc75slb9HsSvUSg72Ph5wEpquPbI8FKk9HhmKzkJ+nca9z+PizQ223pKolYi/uoMZKHOcbGQ
	rLvsgzkFxMmX3OBLQQPBYwuviYBSTIOUmb5LrcdRwLru3tZIqKkRW7smUG3BgKgyBxLT1QRB4ck
	SQpApSd8or+tf+4md5cXSqg/P1lHTY3ZGg3SzwIupJ5v4rxe+dM2u/2n+2+oTw8fRS3GBltWUE7
	zlj8uWmac8JLP/TcwmWZMV2LAnOiV+Ydntv1Z1pxYQldVGGuLc47Vm4KzeReyDqkAmJ0WPtXj8j
	tMXaX3meWZzO3yBl/9HWw2qz5KEQ58qZzrZg4/sv/92db6pdSgfRkyZUmBh5++cELkilp+YJ6MA
	CD+2VpifjZfJDFadnpyB3U1UA5Z66t5JJ2cbkF7LZh8iBQ==
X-Received: by 2002:a05:600c:e553:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bb94573c9amr560453265e9.2.1796206257201;
        Wed, 02 Dec 2026 02:10:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:55 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Subject: [PATCH v15 28/35] crypto: amlogic: drop redundant A1 platform data
Date: Wed,  2 Dec 2026 11:10:29 +0100
Message-ID: <20261202101036.116145-8-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101059_307066_B6C5D8A3 
X-CRM114-Status: UNSURE (   9.37  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

meson_a1_pdata is identical to meson_g12a_pdata; drop the duplicate and
reuse
meson_g12a_pdata for the A1 and S4 match entries.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index c11d7d8250ea..d11319425d5f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -305,14 +305,6 @@ static const struct meson_pdata meson_axg_pdata = {
 	.support_192bit_key = true,
 };
 
-static const struct meson_pdata meson_a1_pdata = {
-	.descs_reg = 0x0,
-	.status_reg = 0x8,
-	.setup_desc_cnt = 1,
-	.hasher_supported = true,
-	.support_192bit_key = false,
-};
-
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
@@ -328,11 +320,11 @@ static const struct of_device_id meson_crypto_of_match_table[] = {
 	},
 	{
 		.compatible = "amlogic,a1-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{
 		.compatible = "amlogic,s4-crypto",
-		.data = &meson_a1_pdata,
+		.data = &meson_g12a_pdata,
 	},
 	{},
 };
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
