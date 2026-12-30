Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238DF606A68F
	for <linux-amlogic@archiver.kernel.org>; Wed, 30 Dec 2026 22:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OnhKv7r9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YFqkQGFH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6u3UB09Tg0KdOFM+zmlZwinckfeM9nWXUiBx+hKhO3o=; b=OnhKv7r9udeHA1MfPZArmkJiU4
	lLyycv9DuJD0Y0dtQ/9ARSGrp6FRLNx8rP8cdGn4n3kKWcc/0wlpUpiYYR+A/KtQtYQAQE14rTrub
	/MxYMcwYGK/fnNREi8c7mNr/ykC6FtgVzYsU5z5iRyy4bZd1S4FQlktThnkqNfMPxF2wjgqfz2f0F
	LUwnGTlfq50sYhvKFFuYy+93IHGtZvEMdkNyYNa5hV4tqwrcFGLHaDE4OqMtsF61xg6peS2vdIkzU
	RbKeIzeKd2TRfgWhZ2my+yCGxO+VKEAhlmmqYaLoAAZOUXjbRsfiiCTWEhf2y0hLVP5Fa1jk5mKTS
	h8CPZ63g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2Ca-00000006VHb-1X6f;
	Wed, 30 Dec 2026 22:31:24 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xj2C9-00000006UqY-3y0A
	for linux-amlogic@lists.infradead.org;
	Wed, 30 Dec 2026 22:31:00 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso4647463f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 30 Dec 2026 14:30:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669856; x=1799274656; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=YFqkQGFHgFUyVM8IfYbtvDKBUboHjccHhy4YIyWfyQTpVV0jVubdXwsaM3JeZ2aA83
         KhXc4+cxv18orbou3gbtHzn1vyt48PxckbajWi/uxwwsyMaTiH+gt4pXPJu3j2MEKdsq
         tLO9KMsOkYvgan7s3p26R7agu12/Th9R3V77WaJF71qzERtGqRRSx+1CnNsbEUEx+n41
         GnhP+I5h0QbaAL106L3CQsYdRtHzmpadjq7piCmskCMDGSltUREv8s/DFFmMUnICkwi9
         fs8eXbDQ0Db0FVpz5yCyFAhniq6I8U1eTCr0dfXhbqRCGqZFo1xy3flr+kURr4iMH8NY
         q/Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669856; x=1799274656;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ixcC+DLp8m9X14N1YakIo2QzVbpWeTsqnN3tMb2axVM=;
        b=FU/aOWqBn0Cfg2aeeW1mPaAmOQlPV06V7nD4e3uEyWkIJ3HeXbCJ/KGF0UTPGcqg0o
         v+K1TeQKi4uBbujndIJZ2K/O8pxqZMO/Kfl4OAZEI5i+B85AKSJ08cDh99uyqFLIcvQj
         8y2Lc8XlArBxl3tkW47hIKUYqfFinW6ovO7GWf1ibHN5tQaG6arRJxMoxpTWgNLyNEaG
         vk7BbK8gZCd2+j4zsdgqQ9ePwkK8kdYsTFR8ydnOG+FihXJVxz1XD+taG5UmBxwbxGxj
         /9ZmhtwEvx+sgFFsexLTPUjAyXk3FURWNrVCo8xwYlrCgmJ1aOIUfVqutS2MjawrTqOD
         E9Mg==
X-Forwarded-Encrypted: i=1; AL+hErHgJF2V2RGai0fttP7UeMQlcAqF3MkfSCSz/yKYFadP8D5ij3CFmYa5bfS0P2ORGyX0f+8OoGtgtLEOT9CT@lists.infradead.org
X-Gm-Message-State: AB4q+uHAwq9cLXTl09Cqa8IQOl+OuuQr5sgiwXfgiLfBhbZ5nvAU2h4v
	OlxVox7XKAH0sS74n6y9az06nVWYU9yuesJGJYeT1c0EAsuJDWU/VogGD9gR6vva0b4=
X-Gm-Gg: AZFdTZcLbkxmVUHgpLZsT5AvGFj9vJnGjupyhHKQJx8W5NL+D3uYcXFqOAUi3uaMjYs
	4zOsmaShSORnADINl0z2jlxYE4ahhsrkakM9Fvyg1OqM07aOitHt1WCEvQmcUWyjV1TOA0IIkCz
	Br3wTswfx6fvVmLOeeoGgK+EujivSNS9Lotf4tvE5oPU+W0IGlqS8xMivZIIdcc0XfEmH3jSC+D
	RetodNFpcDiJ5JNpSY9UKruRnt00OjiVZh/QCCe2a3RFcrMLbOc8JterhlxkOYyiWZwOJJ6UJyW
	P6sKCZxmtcAxjK81BjygwG69tEiEcEDXvuXrnBL2tsAs5MlJgQxqiLX/kOS5SgCi7yOXYf4g2kd
	/L91oZ7VWmyWiNDZI1/AvI8F8JVuYQJNBERHk2fD5guvv40jI+11eajIGORWAfs2L0BAPFNDXiO
	JRbk/AVJ8Hd7Fure1Pmm47WgiJRKywu2/XH+J0d6fSDthLevszI3uxcPUx+5VbnprYSKLlIWNT1
	dwOacNDv+3yX+KyBECLyxg7h/MjhdGimKNUyPkZfZVBcPWYNdaGIYEkGFIFVdQEzlSB/wDh/ys0
	OF+eBH36oUIiiRlHfXI7ybKqKSjdaMVPXqA/+FDJ25psvN+kM7xbyCn2Ht9tFrU3ArhC1oayzZ9
	CnsjlfoiA3laCpZs=
X-Received: by 2002:a5d:5d09:0:b0:4f1:4ed1:2626 with SMTP id ffacd0b85a97d-4f14ed127b2mr32328429f8f.55.1798669856185;
        Wed, 30 Dec 2026 14:30:56 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efef94c775sm63163757f8f.31.2026.12.30.14.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:30:55 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:37 +0100
Subject: [PATCH v2 02/15] clk: report a rate of 0 when a clock cannot be
 resumed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261230-clk-ccf-range-fixups-v2-2-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>, 
 Sashiko <sashiko-bot@kernel.org>, stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1607; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=cWnp36sdgoBK+X0ImJMFPXbUX7CUrS8VXpnW3k/M6hg=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbZJ37WZdDl72jIOB+5XpZMma5y+E5zVcDtlkxTm3p
 TKf+YtfRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACbyoJHhr3hinf06r/nrVnMv
 5QpsV72r6tU3/UYd7wobnqsbXnV8EWRkOOS4buXNFTd8rBbGWbyZMvv0rm+HBE7dOP787+/ZMez
 XctkA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_143058_083253_80EBD0D9 
X-CRM114-Status: GOOD (  16.38  )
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

If clk_recalc() cannot resume the device of a clock, it returns the rate of
the parent. This is just a guess, likely to be wrong, and it silently
ignores the problem.

Return 0 instead, to report that the rate is unknown. recalc_rate() already
has to do so when a driver cannot figure out the rate, and the clk core
does the same for a clock whose parent is not known yet.

Fixes: 9a34b45397e5 ("clk: Add support for runtime PM")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-278496@kernel.org
Cc: <stable+noautosel@kernel.org> # unlikely error path, clk_get_rate() behaviour change
Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 9ed58c088d02..6f6ef93a6339 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -1979,12 +1979,18 @@ EXPORT_SYMBOL_GPL(clk_get_accuracy);
 static unsigned long clk_recalc(struct clk_core *core,
 				unsigned long parent_rate)
 {
-	unsigned long rate = parent_rate;
+	unsigned long rate;
+
+	if (!core->ops->recalc_rate)
+		return parent_rate;
+
+	/* The rate is unknown if the clock cannot be read */
+	if (clk_pm_runtime_get(core))
+		return 0;
+
+	rate = core->ops->recalc_rate(core->hw, parent_rate);
+	clk_pm_runtime_put(core);
 
-	if (core->ops->recalc_rate && !clk_pm_runtime_get(core)) {
-		rate = core->ops->recalc_rate(core->hw, parent_rate);
-		clk_pm_runtime_put(core);
-	}
 	return rate;
 }
 

-- 
2.53.0


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
