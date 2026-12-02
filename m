Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5775260A6F52
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qvMHWZ71;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MO8veTYf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+M49PWzcf4YDYB8RAZ3EwyanuoCNUpJLOrUe1RZOBpo=; b=qvMHWZ71pp8oQEqqbxgfOHzfMM
	QR6hbpgDXLiI1FkE++vadM5GWOUHRhbYwHVDtkG44CdMwmxKOfFnlu3RqpwL/3Qruitq18LVVEGni
	AKgf5rjgzhkNtYJ5KysHOe3DskXB65XG0FCMfDnGrHpY2LCpwAuTo7Rvm8/O1u8U+4JaTPJ+uUHEA
	+90fJXc7oURiFTBiEITkx2S2JMxk4xw6apjluSbgsfeq9vIt5En//MTKd0BknluK8uN/fSJastrH0
	oPi1J63KIREwFkQCkt+7myY3ZaRGtLE/A21WBVXfwlrPMH2lVGJQ9ShTXaM0rbrkkOM9V7c2R3C9/
	/F1g2RBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFr-0000000B1bD-3LXl;
	Wed, 02 Dec 2026 10:08:03 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFi-0000000B1Dv-09Xo
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:57 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-491971ac844so11175719f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206072; x=1796810872; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=MO8veTYfhc8sYS76ktf8vI6/x22AL7NDzEci/ilWRspRy43ZyPzf+2PX3g/fLuAbVE
         aMEyhh1tdkdo/vjddgAJIerKXGgji6MHxF9X5az8F9Q5PJyAxhuoPrp91CYEza/qnx0a
         L4BsnWbJsyhxBO+tTqgkCm+i/bu+65YXjJlbDkYHappHBqfT3BJ5ZzDuxAwfJHICoMW2
         Vy5O2fswdiB+GOZ9yU3uxZuao9TZo+6RGAiYcVo9ifyb26HLv5jgSwzqT5mirjLhbZsx
         b7DttCiilSVW5HptVS9JOzD5H+oVljVQ1d17C4BWNDQAoAgqw+Um2cyUqLJcJ01MU5j9
         xmqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206072; x=1796810872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gx6IAGUhIBTgYnVBk5xC30b8qvjEY8GpKnypWNAZ4L4=;
        b=RZQw3WwODYDh0IoYJq6xbmkVG7P5RUUQOxV04kvku5KCgloNUCGf5Gckx+gtavRECQ
         RgKmlSeff4JU0D8pjyZN+ADqW0AZluY+0GccVhgiw2gNb/r7CID6Y0EqrwoYNlWkC6CW
         Mpg3ysnhBww52FeFi3eqgNV8pjRt0JRosqhTlJaiakEwLIKTGzsd8AvSF7m1cX5YO6di
         PpRyDp/UiEC/GCFhtT9G6RCdCVMQQjlcBGOS/7mP5fty0v211jOyuERmMNOU4WhTHP8l
         0W82MRgN+mkcKZV5zDdGywG+P0GP9Qf6m7mwAGn7xmPeIX37r9zz5fqYJklFKfd0pj+F
         UyTw==
X-Forwarded-Encrypted: i=1; AL+hErF/nUepwjWJ2EYyqsYNdCTfTNrB1ml30FU/WNN2zI8jvrEBCw8IOWFF1aX4EgkP1zSFo7oUETCdjuy99Hzi@lists.infradead.org
X-Gm-Message-State: APuU4Z+hwP4/MAxOouKpM5cc2RkKXWSM4lkJs/b1Hj50/Yp+79yFQIyB
	he9IFZUBMNTtqUpkNa3dPA0putghz0WEhHPJU4HQKeez9LSk01WC8FIt
X-Gm-Gg: AZFdTZcRFk5ekI4m/Z8+dPtJKNANQ1R7/49T2QrvsxTEhf4GrBLkhXz6g+Q7XyW89pk
	bScKKJTDp2oujjHnJYaLKT/9dQ1w2WrFZuDVsU094aZsUsbkGLa88sHpFTS/hb/mIIIcGZuApru
	kSwLY8sSXMH95HIeVlLkDeAleQ09CTbeic2XSUK9JRfzNkTavE9hHWLSkovx0Sl4FJxt3L3bf03
	n/sggVKu5sHXccqiROyMyOOzJ8ji3KHJepfMG69KKEOx+ClfyHBw+AuKKT7dn0YVGVxlC1Qwx6t
	qVYCbr3nYP8IPm45lMwafQ5zTdAzaIMq4ilYY7HjnUsAmJd67H/lDwBXef2HJY7ICFOSntIvhQC
	LYg2uQ4+6ApeC1UrNb9GfKy2sRwSOc5L9lh9FLDZtSAlIspM9yuIodJT2Lqkz/bB0KmvGplzlk2
	v8SiFzOih22FvVdBlT39INaA0HkhT46Y9qecirW/A1zq+nbISQ45M2K/7BAGaIiXg1qgMBsMi0p
	C+0icWhSh0Q3MKtHZXEzLe6Y3XznOYvXWo7zuTooUUP5zuRIjjYmvvzfVYY8xLG4IbC/aPy7bSY
	ZK5FuI9koXmEZO3yOyG+xFklxiHRAwzWu0ufkbI2uU2o/Q==
X-Received: by 2002:a05:6000:470c:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4abb225fb4bmr75333173f8f.32.1796206071949;
        Wed, 02 Dec 2026 02:07:51 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:50 -0800 (PST)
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
	Conor Dooley <conor+dt@kernel.org>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 15/35] crypto: amlogic - Add support for G12-series
Date: Wed,  2 Dec 2026 11:06:54 +0100
Message-ID: <20261202100714.115460-16-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020754_220531_DBBCBCD2 
X-CRM114-Status: GOOD (  10.16  )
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

Tested via tcrypt module and with custom tests.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index f530e238812e..0fb0da20e06b 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -282,11 +282,23 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.support_192bit_key = true,
 };
 
+static const struct meson_pdata meson_g12a_pdata = {
+	.descs_reg = 0x0,
+	.status_reg = 0x8,
+	.setup_desc_cnt = 1,
+	.hasher_supported = true,
+	.support_192bit_key = false,
+};
+
 static const struct of_device_id meson_crypto_of_match_table[] = {
 	{
 		.compatible = "amlogic,gxl-crypto",
 		.data = &meson_gxl_pdata,
 	},
+	{
+		.compatible = "amlogic,g12a-crypto",
+		.data = &meson_g12a_pdata,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_crypto_of_match_table);
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
