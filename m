Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97EA6606A698
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QerK+CIT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=boUdtrs6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tOOThueZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=BXfFmfwk3mwEwLzx0lDqhPLx+hRNW3PQ20AMj+T/SIA=; b=QerK+CIT38oLYUlIwig1jPilPE
	e+nL3Pu422RS9swWn3jgQ1uLZO/nJrDN3aJZk6Uw1pmF1dzkCX95zSo3ofAoZunCieLWqGcuE12xq
	8mvwuwVk0qwmWj6VBdyNeDmxuQiTMpyQ21GRKuBtDxKJjBDLmf4W+roiEW5kXGFf+5K1Sa26IDXJh
	noeSZuojfQC3DZ5jA3y6dUED+1Ggonq0UpS8KGnw4jhaG760sNLNeWAbJzjjrBdHf3IvFR/e7n0rZ
	AlaTfYPFvFXlYET4IX3PXJMIfY/ncdkYTjgsRPzD8eYgVGvRu+n8CZZcg1LqRk7SHKWyi/Dzys2yU
	VtqKr9dw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFr-0000000B1Ze-0OtU;
	Wed, 02 Dec 2026 10:08:03 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFl-0000000B1LV-0Ss8
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=; b=boUdtrs6z2yImGFgdG58uzGl1D
	fCe3uif9xIeBkVZ2c0vk36l1ePrYlLCokOnGggtnkgYiu3EaRA8XUgmL4V7JOxwSHwbYTgeq3zdvk
	BxR1l8hkT/4tJSE5VC1665+rD4NgesBCJ8ktY2wx7nz8nAUsDEL6jbhX/0ITyiBKcat+LINDQQ45d
	1n8VlzpAB62Ljryw0vXktrF+h2MIOsgzuiIIkPB28uo7rNCsRwOdpAl8ZSmlfsn2V9Jv7BvQ0K5im
	Cy/ysWjPp3gbjGLm6QzIR2/wqwxX7zDyzhz6b2l46NqDuwTNs6uqfmLxkTcMSQvON9aID4YT7JGj9
	ICSKZL/A==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFd-00000006SM9-1g4J
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:55 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119641195e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206067; x=1796810867; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=tOOThueZc7V/K/C80VexFpBCBiFTZl/gf2MAtgMezLAekxXBMh63MoG3zMopSoAgdk
         cHi82SWA46uACWxQWK/Kg1A4oaYFyKoXDNdLZla7ISMRwfHn4dhxWmtdN9fcYC1pOxZB
         Bz3PhfuNq0oWKrYVpWn9uWo+0Zwu5DlOQww8zw+HNsoywSJxwc8zSi8LN8nf9b+IAEmL
         kWAvyydRz9Y9FWEnZswMgnvYrJ2Y7Z0Nbh3ixqZQ+MOtXPQ63rp4LBDoPbghD2q6Ce39
         iDiHu05cIYlxtVPdkTeAoWjy06Pi15Wwwbmwr37WJmenvZ8QE5BfWAXbWzvKkGQWI3l/
         LycQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206067; x=1796810867;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2W0O+rrQNcmujuWeDjhjio7pia16U3RxCCpWxNH7ONo=;
        b=1+8jI50N64t5oo6kY5dhxHO7VF+ac8HAuWJoxiw6YLaaEYAmNqWnYb2NqdXJK6GBCf
         OfRxTZPB0n+Tw9EjypHouprZzMo8wB34ZZcuPmFGy3z+9Kkjm4vBPNZFMHS8N14IGxMb
         kfjGU8E9M9qtYPKhJk7wIB3phSYDVg7hpv4eTNUw5hk4d2AY1nfPru1Bmvqb1JfbcgDU
         KJa4GwD8jBWPm0kY+qc7ldLsXpsM1egBam3g7AgiqHPUMkNMPtiz9eS3pAiXupMhlvyt
         IHTWjIcJtlGNOaHT2yBFz7ZGC2cPaeJ6V8yVpPpZG5YhM0/FjFJ4QQYm9HNGXI4fVgLh
         LPWg==
X-Forwarded-Encrypted: i=1; AL+hErH6k82R9VtjO22tcN3lonGrGaXCvy+vyoK43ZpJptTmqQIhNfP/o5PWabQcUSxYz4mG962CocoVdqwOaAuD@lists.infradead.org
X-Gm-Message-State: APuU4Z9E8gcxux8I7pjSDpeENgQUA6nOecvVt0i5p32tL0FbROdJxUWG
	ufTktmbNznJacllMK+vqY3gk46wcRJvsLa4dhEQtinw9EfVeZeWeaNRE
X-Gm-Gg: AZFdTZfR/zZ96clQDCmKmtWfgkQ0hWxP7QmAs54JVbPdBTNjzKHoWvCtk6MomxyOi6m
	k6cwL7WXpByWornARCjluyS6+tVM+nsTnZkCulVBOfuN7Q0uOxW25qAIA6LaVfsg1njxo/euRal
	9g/snKK0nLtDKXMn21Oxg1k35EX5yA4OlGzlME9r05SDieYdCUGM4g1/Ev33grj2OKcXKJMOiL2
	SE/Kyvia0mrd9d4U0P0Oh2SmAI5VZad9X5Zc/aLNrDoRYXIHUy/dCxViVqFuRhmgDqgtZ2jlFV3
	vOXUfrvaYZDK8tWlGjDrwfeaD9q2JjryR5k7zpvonJmPEbqL2BqWPUsI0giOl3HpXGJ0cqoOQGh
	GJ9cEraaIHusnZyRDHoCp+iVztnseUW9r6uDVGeg4lugzaf/pbbgeuEE1MO8ANI3v8t66FpnLFo
	NyfaaljGww3utCn0oPBf+p8tQUvRgfarv7diLWnAqamBExQGrqVKx6Yg0O1QdFGBUBquCn/2cnX
	QscrB/fcASjONEV4Q99mIb9N/HAJEIqD1WbJwYYLIrKNdutrStOOD1Y+bZduO3axcgKdPMyaNkT
	Az5IXYET19fgNH4A7MZziW9reBuVmbMzXuI+ED4JkTRjhg==
X-Received: by 2002:a05:600c:34d0:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bb889428eamr809375645e9.34.1796206067471;
        Wed, 02 Dec 2026 02:07:47 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:46 -0800 (PST)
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
Subject: [PATCH v15 14/35] crypto: amlogic - Use fallback for 192-bit keys
Date: Wed,  2 Dec 2026 11:06:53 +0100
Message-ID: <20261202100714.115460-15-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100749_517343_80C2D6CB 
X-CRM114-Status: GOOD (  12.31  )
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

Unforunately, not all Amlogic SoC's have a 192-bit key
support for AES algo. In this case, use fallback.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 7 +++++++
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 1 +
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 10 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index df42940f1112..6070ee6b488e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -41,6 +41,13 @@ static bool meson_cipher_need_fallback_sg(struct skcipher_request *areq,
 
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
+	struct crypto_skcipher *tfm = crypto_skcipher_reqtfm(areq);
+	struct meson_cipher_tfm_ctx *op = crypto_skcipher_ctx_dma(tfm);
+	struct meson_dev *mc = op->mc;
+
+	if (op->keymode == DESC_MODE_AES_192 && !mc->pdata->support_192bit_key)
+		return true;
+
 	if (areq->cryptlen == 0)
 		return true;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 9676b86a5089..f530e238812e 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -279,6 +279,7 @@ static const struct meson_pdata meson_gxl_pdata = {
 	.status_reg = 0x4,
 	.setup_desc_cnt = 3,
 	.hasher_supported = false,
+	.support_192bit_key = true,
 };
 
 static const struct of_device_id meson_crypto_of_match_table[] = {
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index b092d0c89cd8..a44290fcf3a0 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -94,12 +94,14 @@ struct meson_flow {
  * @reg_status:	offset to status register
  * @setup_desc_cnt:	number of setup descriptor to configure.
  * @hasher_supported:	indecates whether hasher is supported.
+ * @support_192bit_key:	indicates whether platform support AES 192-bit key
  */
 struct meson_pdata {
 	u32 descs_reg;
 	u32 status_reg;
 	u32 setup_desc_cnt;
 	bool hasher_supported;
+	bool support_192bit_key;
 };
 
 /*
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
