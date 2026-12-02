Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42DF606A339
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0ZvfddAR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=bN3EiQJG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCGUjmpx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qqmZLJAt3OyER9VpjZJhfsFYYWkfgVa1n1ZTC34lJdY=; b=0ZvfddAR6SOXdsnGmmdJdyyaaG
	4GBthAjKeucfPWBnP0OS5Y8MKmT/t/2io1ZlzC9oIrEGC6Hqb36ZFlXu7rJK14cjJ8sQBe6+sQMkX
	1fjTwet/wJAsoHrePZzTulxET/N+VCwxTxs4JJrZ+l459Cai9rBVg8C4eY+uafwr58QWL69B1Jyam
	xyLl5btMantWdCraZon55UPwaz88EU/NLTunlnMhqYcQmmY8rlI/ceTx/qzAbEX8pn/Q+ASI+2FQk
	j4Yr0BXJ/a+T8t6iw1o8P1juHer80VNyzDUGsndJS5vvwxK9XCmqoWH0aIk3JmKrsQUlDuiW8yhlS
	T3rMXRnw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhG1-0000000B1v1-0Jvs;
	Wed, 02 Dec 2026 10:08:13 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFx-0000000B1ml-3qrb
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:08:10 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=; b=bN3EiQJGtGxHgzfep4dRz+T2dq
	iaCHT+zCF7Kee1dXcqZ26xuWDufmWD5KkDJdOrCT8gGSWHCJoAMLdfpjdwwPYblOWK6fnNcUkbzOW
	wjaCISxF6CG2NGXPgfgyc2bhBBnHImgbdUBj5L81bA0gPSIGsTUnNqApG+Df8P/lacltYxd1ihFMd
	HjZnqAihyrfPU3gaSX4XB4Ffr9hLfYItC0CYIZ23zs+Y6Jj/nUjjPulRh2xmGMltlkzGGtMj1uc8U
	Lu6O6y4SMmFnnrs4E+QFeKn9nX6b3GDA1qBQhMIyDuHofpPyH6O3KwQ9+cJ2xk7nbnJqqLJTcuhgp
	VmSYo3bw==;
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFX-0000000C8CK-1Dac
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:08:02 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119640265e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206061; x=1796810861; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=oCGUjmpxPYXnsY+cKAAUhayAYvyNMoZU/OOBRCe5e63SGdmz9hWyxAt3T9neRZgq+L
         pUCcw68zyDFUV8OWE0dwVJL+BXqpNHKSfiiPE85CVEJYUNokcLz6bFDXYPv7azOqshbt
         Ffd6C7UiVFjYdTzJIRfnP81k6R291ieT16gBGQswgE54y0k4cW8Vz/6v6orOC4SKmuEv
         TKVzb2mYBgePTSxZAWZQUdw8xNOZ+9OljqpejURTPzRar+bMpRa4clJKBmFqtKFtLqhy
         0LUOcccyGvrmkHjRZnw+V+W1HQqx6w2NiYlUD4T9ZP5WhpPv4xdSX+HG1AimDc3yRJAQ
         +QnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206061; x=1796810861;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8caqw5VOHObHa9i6jaNTfn3l3k3FsQZTUOVIpve7oUM=;
        b=kQZeTPZ9ptu4vPoeObYvFVt9O0U51p80lTmnZ0TMuyzn9CL5ajG9/N+VQJjfoKKLeg
         9/C3sO1XFDfII9zyJ6PxyW4pevXurnX1kFoxlMyFoJMtapcBsiycKQX2xPT6f4PsRNyB
         Lrq+srbCCcqk+f/Y06GKC/Z81gMsTNnr6eiScNXBPa8OyG3HpFNdwz6ld5ky8rapjE78
         RSdX3/8tpUY4UhDdycwpRWeD08uZfQwZ2QyuSluc9QhVcJH74zDl6zNmLfRIq7AV6uta
         MxeKk69Va2ranUiMwSQYH57G7HgBnKgH+BhY0xzhIVUy/QcSkgk/BiwA3ybcHE5fLyjw
         nU5Q==
X-Forwarded-Encrypted: i=1; AL+hErEyEyYENohie1vP8pZdoe9acZyrAudg+S2t+kq3Hacligghqfsj+WaGwN9aIqoiUcR1EdJjfaHTIFiKFOar@lists.infradead.org
X-Gm-Message-State: APuU4Z/JtqJe3ll4pJrNMYsxlZG1n+JMnnUeU/Y6+m58x+bqHh21o34I
	jiA9H6fGuggB4jJunvuTgPyk2I2rzRD+SEwMRWGzWfsBSFTQCFdDnoB0
X-Gm-Gg: AZFdTZe3YYw9KxKHY7f0MoFS7nNbMpRdwPxOLyBkeBq0iwj3+9qHc5qrNXXI1ofHrMB
	+ZqUd+ofQ7HFM/sPSDHJknZ76QJAAUa6LDi9NZCqbT/CRdEyR0TXSvWYmzjw1bnWcezO1+vhmBe
	qDgEmlg0x0g9c4FWCBYHjvnkXR3IbIFzxdkR15AFzDphFOpV461jLYUqHim2lgn3bY7nMTvW2xS
	YxAKmm2baf6yCTF0M4a/XBz2I0T2uAG6fXqQiY7USHLuGKfTQonhoxI5E0cbYbw+2RwN7PqyMuC
	IJckFQ9peEKPvPDFCC+Coo2LYAocGSWwRNohwWDx/OccdTLZtmKldza+FsFyi3RbzpEftbkLpJB
	u0sYaFNqEbjdC2DrdxRwcRx/DKG6zDV1Py8fnGqAmKfj0kcKMOEueZBZJ+oiw99vgEoL5OTPRqs
	Jf6H+Q2lDhtIwJ/GIRgcc5Bq6bzTWPYKoYAyVT508qCNtB3zMUc1xCMD3A9dO9yt+tGe+1tbdyL
	GjG/Z2ksWzugcus3dUZEfFhKkHoLsOaED/pkZ6k1FiJs0ESGjZ0rJWieyAvV6rOi1M014Ajz3mX
	Z/yUD9oLJLNZmoRv7iWfAUB6Ug1OlPgNiKaw1c+it/DThA==
X-Received: by 2002:a05:600c:4f15:b0:4bb:6861:657d with SMTP id 5b1f17b1804b1-4bb88923954mr933681195e9.21.1796206060766;
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:40 -0800 (PST)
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
Subject: [PATCH v15 10/35] crypto: amlogic - Cleanup defines
Date: Wed,  2 Dec 2026 11:06:49 +0100
Message-ID: <20261202100714.115460-11-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100743_634690_85A55271 
X-CRM114-Status: GOOD (  14.53  )
X-Spam-Score: -0.2 (/)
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

It is bad to use hardcoded values directly in the code.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 24 ++++++++++-----------
 drivers/crypto/amlogic/amlogic-gxl.h        | 16 ++++++++------
 2 files changed, 21 insertions(+), 19 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 00d3247ebea1..c17ce5cc70a8 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -141,8 +141,8 @@ static int meson_cipher(struct skcipher_request *areq)
 						 ivsize, 0);
 		}
 	}
-	if (keyivlen == 24)
-		keyivlen = 32;
+	if (keyivlen == AES_KEYSIZE_192)
+		keyivlen = AES_MAX_KEY_SIZE;
 
 	phykeyiv = dma_map_single(mc->dev, bkeyiv, keyivlen,
 				  DMA_TO_DEVICE);
@@ -161,7 +161,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		todo = min(keyivlen - eat, 16u);
 		desc->t_src = cpu_to_le32(phykeyiv + i * 16);
 		desc->t_dst = cpu_to_le32(i * 16);
-		v = (MODE_KEY << 20) | DESC_OWN | 16;
+		v = DESC_MODE_KEY | DESC_OWN | 16;
 		desc->t_status = cpu_to_le32(v);
 
 		eat += todo;
@@ -214,7 +214,7 @@ static int meson_cipher(struct skcipher_request *areq)
 		desc->t_src = cpu_to_le32(sg_dma_address(src_sg));
 		desc->t_dst = cpu_to_le32(sg_dma_address(dst_sg));
 		todo = min(len, sg_dma_len(src_sg));
-		v = (op->keymode << 20) | DESC_OWN | todo | (algt->blockmode << 26);
+		v = op->keymode | DESC_OWN | todo | algt->blockmode;
 		if (rctx->op_dir)
 			v |= DESC_ENCRYPTION;
 		len -= todo;
@@ -363,14 +363,14 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	struct meson_dev *mc = op->mc;
 
 	switch (keylen) {
-	case 128 / 8:
-		op->keymode = MODE_AES_128;
+	case AES_KEYSIZE_128:
+		op->keymode = DESC_MODE_AES_128;
 		break;
-	case 192 / 8:
-		op->keymode = MODE_AES_192;
+	case AES_KEYSIZE_192:
+		op->keymode = DESC_MODE_AES_192;
 		break;
-	case 256 / 8:
-		op->keymode = MODE_AES_256;
+	case AES_KEYSIZE_256:
+		op->keymode = DESC_MODE_AES_256;
 		break;
 	default:
 		dev_dbg(mc->dev, "ERROR: Invalid keylen %u\n", keylen);
@@ -388,7 +388,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 static struct meson_alg_template algs[] = {
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_CBC,
+	.blockmode = DESC_OPMODE_CBC,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "cbc(aes)",
@@ -417,7 +417,7 @@ static struct meson_alg_template algs[] = {
 },
 {
 	.type = CRYPTO_ALG_TYPE_SKCIPHER,
-	.blockmode = MESON_OPMODE_ECB,
+	.blockmode = DESC_OPMODE_ECB,
 	.alg.skcipher.base = {
 		.base = {
 			.cra_name = "ecb(aes)",
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 608ce75f027a..15b4335942d5 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -11,19 +11,21 @@
 #include <linux/crypto.h>
 #include <linux/scatterlist.h>
 
-#define MODE_KEY 1
-#define MODE_AES_128 0x8
-#define MODE_AES_192 0x9
-#define MODE_AES_256 0xa
-
 #define MESON_DECRYPT 0
 #define MESON_ENCRYPT 1
 
-#define MESON_OPMODE_ECB 0
-#define MESON_OPMODE_CBC 1
+#define DESC_MODE_KEY (0x1 << 20)
+#define DESC_MODE_AES_128 (0x8 << 20)
+#define DESC_MODE_AES_192 (0x9 << 20)
+#define DESC_MODE_AES_256 (0xa << 20)
 
 #define MAXDESC 64
 
+#define DESC_OPMODE_ECB (0 << 26)
+#define DESC_OPMODE_CBC (1 << 26)
+
+#define DESC_MAXLEN GENMASK(16, 0)
+
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
