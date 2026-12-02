Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838FB606A6AF
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DI3KfDOO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fc02v0Tl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xCopMac5EsFlMuFyeQUfJNemnvg2irra/kVTcqQ0fgs=; b=DI3KfDOOcOlwu0xkOmUSy+sdy7
	s9QK1Ow8BmufvyMoZzePHvRwhmXpklwmq31yWMcX87VAu9ruvJPPl4mMSwGJRinJw/y4RQVZaa2or
	k6OAkHTMrlztCUwM7qpilwtNv77tTIuyvdGvIjsDCZp6AzT68NjVU5H6BtlnqPUU2Nunx+nnpuRaa
	5+IXHolsJmxWz6KAkf/ZHtjS3FolhR8ufjLfgkIY305Vz6V8ThOana5YvfO2njWguYLQ6Yc7BjxFY
	znQEBe/v7exyItPmZrGsdBX3KdN6cte+ALCqqBXy+gJxgKlPPTcgiexLfj0Oh+u8R0yGObgro9vrS
	AkK9OewA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFt-0000000B1eX-2742;
	Wed, 02 Dec 2026 10:08:05 +0000
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFm-0000000B1OO-3fn4
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:08:00 +0000
Received: by mail-wr1-x42a.google.com with SMTP id ffacd0b85a97d-48dee593f18so12246437f8f.3
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206077; x=1796810877; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=Fc02v0Tla4klLfskcJjjic6O21A031pNaaZ63t7tWSLcp+PDur+u0BSIjVSEH8fjQN
         IwVpTpz9abcroOsPIjU+St+46NnfS/Xuxk0BI3m8MBKXrs+vZRiVb81QI9Iz0m9viigv
         1c5A2IWmPEuYNp82QeoOIpNyj0u7wl+nVY3Kbo9Vm9tWlXjeXTC176dQKPvjzfSc1nH4
         vt7gBh7S23eLLTxzMkWOBgnNL3euXOq2pjC2Xmww3y4uux8K0IygENta98oUjLM78RGj
         N0WFOpjokUn6pnQkOMVcDjVokFm4splzEXtyIMsJg9t5IIDO5Pl2qhyzIQ9FCOugSLER
         QRSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206077; x=1796810877;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6o5PkBcDr5mo9vn6AHRcwo7DgEVc20BXfKxW4pDcM60=;
        b=zclv4j+TS9fOYjPcpOYbFTFJX0Kj3qZtxe4Rku0/NTy8oK5uIMbOd3lVa63cLRlKkv
         me+19IuEFi0Z3f3FyqAgDfCpqetQniqKahPjeQLQm20lbPRICwRgcT9mHhwcNq9urdAo
         fnokWHKAkpFERGHlqUO8pb3JfW+GwC/TzhcXzACPi74eMwqcBMKMvYMnNLfVfCgzUfv1
         rD+6EJdoerb9aajy5Vb5gfSQ4l8AS9hjXqYKYjosw7hHbTrcMX6wUY7Lj4APh5TjGuht
         WqUR4VaBvlMVBeISgOqv3+Coo8cgX+5Gc2u4tEsf+WGqBJNFEWfSLVmkr7laL4cdG8r7
         8Akw==
X-Forwarded-Encrypted: i=1; AL+hErFeftNyfuw15ir/X/v1s7e+bNTb8cUnE1JykiPFmrdxDr7bwpuD1pnbwsdGR0b4nok95EUWqfImYysY/UEH@lists.infradead.org
X-Gm-Message-State: APuU4Z86Gcf2IR/bxZtn21cGejSml3AIAUM87/4Po37+2w5WNS8BqUOp
	Tnm1RBrLt0FJlwM+fvrQWDAl/kbb+AzVrWiGe0ORgMPCWdYrv3sMvC+T
X-Gm-Gg: AZFdTZfmtg2ZPBh0Nr5T7nUyuwqpAxjxnY4mPsF+lgP4sPfKhMrQYQCwH5Kk6wqNjXF
	P5ZM2NC7IwEzmjiYRvNk7V+EIdLYK//ZmiGRZM1iyIRSeQ6yFvjKxmK0StgPdi0uANGz/18Spds
	UjlXxk0/MJ870ixEBz2V3VQ1fP4lUe+adkeEEhWzvXy+UCDNBaQYg7brMvq3m3yMxP1d8hdjm17
	cbvSiTed0tKH/LrieWeZ2pIgCNouVA5R12xYZz7tR3DljG2mJrYleMkxSR/UvAVQDN6smwgQtP1
	TfoWcjIeMwDRucLRBcoGh7/0aSp3ovJ7AQikyEbvAO9OkaA2R/7zu6+wXmmXQSM6DJpNT/OKsJy
	TbZ3i2huwD6NSfh/bTmgWp30okyCCwyY+OJKeG0yc9kRWYDRdAoAEhcmTmmB7rgq4R3oH/1cJHs
	L3bK3/GmYWQ6/UmJP7KZLOyAkkKwRNGi4xLAPFg6W1pnVqKsCdtB7iX1kMK6nlnDrEpunnAJ1Bu
	9H+N+QsVJWqWMTeKr2W4tnjBIaKr+0cjVK/ch6v6JhtePM3KMSdBACqMoNvI+VhShja58bI32wj
	U7yJKrtqU/9jSUy06rmMwypI+WkcnyCtAveVy5DBZlIuTw==
X-Received: by 2002:a05:6000:2887:b0:4b3:e5d7:215a with SMTP id ffacd0b85a97d-4b3e5d72317mr63392472f8f.24.1796206076867;
        Wed, 02 Dec 2026 02:07:56 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:55 -0800 (PST)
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
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH v15 18/35] crypto: amlogic: g12: drop CRYPTO_ALG_ALLOCATES_MEMORY
Date: Wed,  2 Dec 2026 11:06:57 +0100
Message-ID: <20261202100714.115460-19-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020759_019295_077D3871 
X-CRM114-Status: GOOD (  11.65  )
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

The driver queues requests to a crypto_engine kthread and does not
allocate memory per request, so CRYPTO_ALG_ALLOCATES_MEMORY is stale.

dm-crypt allocates its skcipher with a mask that excludes
implementations carrying CRYPTO_ALG_ALLOCATES_MEMORY, which prevented
the hardware cipher from being selected.  Dropping the flag lets
dm-crypt bind to the engine.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 6070ee6b488e..72892fdcd55d 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -498,7 +498,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
@@ -526,7 +526,7 @@ static struct meson_alg_template algs[] = {
 			.cra_priority = 400,
 			.cra_blocksize = AES_BLOCK_SIZE,
 			.cra_flags = CRYPTO_ALG_TYPE_SKCIPHER |
-				CRYPTO_ALG_ASYNC | CRYPTO_ALG_ALLOCATES_MEMORY |
+				CRYPTO_ALG_ASYNC |
 				CRYPTO_ALG_NEED_FALLBACK,
 			.cra_module = THIS_MODULE,
 			.cra_alignmask = 0xf,
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
