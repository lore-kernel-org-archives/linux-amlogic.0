Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80F4F60A3826
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wd9KropI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=MzU/T0B3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cox0/4Am
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=laCPNW/rp2zLTzpf/gLVmopzo2+SXW5EkJmggMTzAPw=; b=wd9KropIdHu989Ogj01O564kgW
	49ROOeZ7XHBe3UC9VaaWeNnA4zxPn+ibyimGp523HfEMIDQs94XCpKDmShQmR6bTgRflXqDQS0Qbu
	TYPZv4vxBZB8TxoQv4DCR0/6+/ycIkmeKZYyCisFYjDvO3gmBS9u9nBPurFC3a/ePmhq+4XSbTAGM
	mn85NRRm853dnfghYDrLJTKRH07jkj5VGXMxXRemrqkAyTulVxmmvNhuais3sgBgB4JgM/Fiu3eza
	QjYbyEJ2THbJGZC+hGZ3WeXvr4hTZDi4cWmRB+YIoIzP/KRNjv74e4CvtUdGg6dolXbgGRO+MWVBT
	UzuqBvWg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFa-0000000B12m-3sF3;
	Wed, 02 Dec 2026 10:07:46 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFY-0000000B0v9-0Tjg
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:07:44 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=; b=MzU/T0B3kqgrqBGbhRY1YIdote
	sjSyZj2sGcfO3Vs+HDqabDjqzmzDFtR9kX1GLSYzABqjiz60Zhq7iNOjKqE2bWh4jMxeMGRB7lcIl
	1hxXR88byRsGzhSQ5kGbgs+R5mKfmIDjM0BjoDG+dwxNkfUZIitKrkE/3DNStdKcmC9mL5FH4l9Vq
	zTWN+z2Es1YWwAx2CUDfmaEiePrkxszVXoYaGK/CJkBa32j3Rmd76bdKbhNPHuC+NIpPBJ/ehFXAH
	pu2xkkUbVG6ygwjj78s+UA11w5dW97Y3rztBmr6g151vMsXbt5IolFub8awXrQjC2nMdsIVpKzDX3
	9N3f/SnQ==;
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhFR-0000000C89o-3x1D
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:07:40 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so9822625f8f.0
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206056; x=1796810856; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=Cox0/4Am/dIIALt6rEpxEUnSki/eAGshG9UcRQu04FtI9s3Wv0EKYix95SJ7K/Ygww
         TQ4f58ApTE4MtcH0YxPqEZm/fvcs0FcNq953TYnWH3+OaFwCxHtSK/zw494U/zUj01pW
         mZIC++fA7B5hh2aZWcRm2dfq95Lbx9nn9lOkC63a5pUtBb2SnKPVSp66yw4DBWOWQcNt
         CmlXN+EurYgWFLagHYv2ImvlTWQNZEggPN9fk3GBYFv4E/G4Tld1HVbXiA0t2BChC6UC
         Nu5VQ//TDa9+7bK4ZzYbPdTjf/Dzadnj3jIocd9LHHfmTP+UarJhlGNdc58L/jcJF5E0
         XiYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206056; x=1796810856;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8JeDzhJHnWOhoqjF2za0cnIeBJ1CpXJloLBRIoPMTc=;
        b=hnzCKhBvtMiJVNcPRDMHOOIzTq7Y84snzBnRNwZPL+6CKr8DDeCXUwaD5Zay6uZ/Yj
         qj3akl64Mi6uLMx4V46fgjN/q2m4zqdoEI0qr3lCMwj7P9LHPGB8cuKm3NWUQKywPLnJ
         LTLjza1aaZg53ZhzuN6r1x2SidMkMctC29YKs+OHnkXkznhmTnvVQO/33yNoSU7rZ26+
         Tdqxt/9y9VTEKPzyU3G7gxmzw/vE8/mk1KNoMr4jYM/f0jyAQo3vtFZUmTIZKFP6KED3
         PON3/w0/4WQGe4wDpNiqMCsWVVVWzuCMeDUCy8A0SENhlJr1Kpt+HjoUp990i31t6FYB
         aRdw==
X-Forwarded-Encrypted: i=1; AL+hErFLtWglVG7k7miGCBBmnxWSrEOHhuO6/2JT58GTRusrz2nfJzePPK0/8JY0LXmQOKLXwAoAJgHOwQlVQyCO@lists.infradead.org
X-Gm-Message-State: APuU4Z8xzdAR3doy52Im5e7tPQq9NvrQQO9hBwkyol48UXZz5rVLRcyI
	9KZxbWUDhwD78PvqH88nsHBwpLujlBXW/vxmxugIezdYwOuwMGXeRNBG
X-Gm-Gg: AZFdTZfvUIuBBmo7v8IAETnpj9czeyNXoXACfyyMPKV5hexosLmYa1uctDR366BBggr
	QtYB2vK7ldwSJK3vxe3LeiPs1VcXsHYLP3yqBGfGZPX1vr803mSB6Qh9vHy7OpZ+aPyYwQINAzX
	aXol0qi4y3AS2DOCEh6E/lFKNFCqLXXCgWReGVFGSvvZWf4Ng3FZSR80q/q0Kw0KJjxtHw5gaXJ
	W9fhzcUt1uNSBs1PykaqyBnfliU6Vfy6tu3q0Aw/eg64q7PYbEu3KMIV/9X48ckERSH+nlc/dVk
	jbDj6XuSt0zh9RQMFVqs7HYNrveSWyvraB032COyb6ts0X796T3EbPRTVKLKd/X3JRVMd6GhtC1
	CCZGLXO8s9gx6jTOGmmBHsn6fSm2qHvhJkIVTWJ9wVo1/UhVlyA0uFqJentbQkmKj3ceFxiUrzH
	48PqnetE1dJWBdPX5LTSrHh9APEOvidQSFNp0RzXCWlKyKydt1vNThEeqiEQl452hVq8vOGm5Ek
	775A6xdaXdhZ8X3d/TGUojPE9WVZt/Ew8MP7jKx02OVf7+c8TOiowfBGhdxpp/vU9XsLK7971o8
	xmC9VwIIpJvJvI/5X/Y2qObk89Efs65HsISBplPj40PXCA==
X-Received: by 2002:a05:6000:420b:b0:4a7:518f:bec2 with SMTP id ffacd0b85a97d-4abb2ce47d7mr78270265f8f.28.1796206055812;
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6a67fe75sm87617495f8f.24.2026.12.02.02.07.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:07:35 -0800 (PST)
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
Subject: [PATCH v15 07/35] crypto: amlogic - Move get_engine_number()
Date: Wed,  2 Dec 2026 11:06:46 +0100
Message-ID: <20261202100714.115460-8-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202100714.115460-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100738_409982_EF75B59B 
X-CRM114-Status: GOOD (  11.70  )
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

Move get_engine_number() function from cipher.c to core.c

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 9 ++-------
 drivers/crypto/amlogic/amlogic-gxl-core.c   | 5 +++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 2 ++
 3 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 62aa82e1cb5d..f6c13d8fcb47 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -17,11 +17,6 @@
 #include <crypto/internal/skcipher.h>
 #include "amlogic-gxl.h"
 
-static int get_engine_number(struct meson_dev *mc)
-{
-	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
-}
-
 static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 {
 	struct scatterlist *src_sg = areq->src;
@@ -297,7 +292,7 @@ int meson_skdecrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_DECRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
@@ -315,7 +310,7 @@ int meson_skencrypt(struct skcipher_request *areq)
 	rctx->op_dir = MESON_ENCRYPT;
 	if (meson_cipher_need_fallback(areq))
 		return meson_cipher_do_fallback(areq);
-	e = get_engine_number(op->mc);
+	e = meson_get_engine_number(op->mc);
 	engine = op->mc->chanlist[e].engine;
 	rctx->flow = e;
 
diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index b972df44e8b5..58d56f352dd6 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -22,6 +22,11 @@
 
 #include "amlogic-gxl.h"
 
+int meson_get_engine_number(struct meson_dev *mc)
+{
+	return atomic_inc_return(&mc->flow) % mc->flow_cnt;
+}
+
 void meson_dma_start(struct meson_dev *mc, int flow)
 {
 	u32 offset = (mc->pdata->descs_reg + flow) << 2;
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 64f2f0e63f12..e14cd5021add 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -159,6 +159,8 @@ struct meson_alg_template {
 #endif
 };
 
+int meson_get_engine_number(struct meson_dev *mc);
+
 void meson_dma_start(struct meson_dev *mc, int flow);
 
 int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
