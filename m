Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A67A160A6F5B
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MvwrhnbJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EaTYCgg8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o/Yw5fbBEKHlwgE0QR0IPzbI+3GGtjttRUrub7vObgw=; b=MvwrhnbJ6ue5rerpZIpMcV8fg4
	4twwXmDX1fezNEcxAa4uf5LTTImXOCjI/q6snMFDV6UMvRRUWkJNrO0GE+u66qULH3Ia594HR0n5Z
	t45B0HFR0ZhPAPcPwW5dNXAr7O4AokLNizW0OL9sk+Zi0ZmC5jo0P1DXbna5K7Aj0hrc4R8ek0nRn
	go9/lXHp6G94i565yjamIWIzGpYm7DuuAWHMaToTV5dQ1LdCRgkYC6S05SdnY6rXexvePf7yw/5mN
	ckIkhWrrVjOzRw304Glnf4Th/3FabUcDQgkYKEjhPkFRT0J+6y9d54Wh5kP39g9K8ZaraXMyZsxIT
	w8QI9tiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIt-0000000B51t-2ieC;
	Wed, 02 Dec 2026 10:11:11 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIl-0000000B4it-1L8Y
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:06 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so117598875e9.1
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:11:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206261; x=1796811061; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=;
        b=EaTYCgg8lgIXnqHaosI7J3cixYUWUwbjNrc2HlTYnJNAZ8gS9T+rd3EGNEySG8WuJ3
         c/ony47GFd+wp4/3ro3TZtGhT5Kfjig5OfjOcKjPqHcJgwoG1T0ZqVgxdf2UQ3/enjpw
         rw+N/D6Oz4MWcE7O/QQxkhZauLq5bj5+ozlakCBgtvQ9GH38CHAhIzTHwPBIW+MWvU3Q
         FBzcoM6Adg1v4q2mXN5ycLhfRoxm2HIrYvqwEWFhi0FV44LYX7n4VQf6r5zYN/qI/oSj
         ooeDSAwwGyl+RpI01uh7qAGh/+9/6smw/GuQthoM1fyHQzrWIDsEnXetvn9Ih5x282BQ
         SBYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206261; x=1796811061;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PyT2m6Y0+C8O2XML8OfZKVxT3ceLrgR+AacBgKhgWu4=;
        b=GjD1CkbLg25bMQRygQ3/LlLSqLllDep44vRkEC15cxY2Sxocqck0U2xL+B59++4M/a
         Qn1sMQzqE33el3TPw1MfZ2/nKU2uoj/bFnhw1FkesYbGQoFhW1WCsqZVZ6Zxl3BKxwq5
         9cNkmADdAnW/kzBjT3YMeBEU5AndLTuRbROGPepj5CEgkjX3pZuyVWMUFJzD2Iyfd5gv
         Q/7TLl7h/J66VY8JeT0RK917MYjx4Y6RObrqMLWspfKN6Uusf5gnZ4gdc9xUbhae37ao
         WpNlMDloS3BWMNmF72J88GT19mt91y2Du7ZAkC2yCNRIUjvNQVa9CkU9w3AZc/2m5AUs
         /g6Q==
X-Forwarded-Encrypted: i=1; AL+hErHxJuILNLdjpXAEINWGfutAldCnLpJF6geTeff0bRQFb1FTFtFDmiwFnUSd5HLQ6ds6gSLRRf6kUJkEHyVA@lists.infradead.org
X-Gm-Message-State: APuU4Z8bQMH6UkYlZ6KYf3AnIsx3+axhZG9SkBDxLqH86OrUnU053lLW
	c8Qv0aZ+PCAd9h6RVJhblWI7hKPrG+BNxj2DYxubbVmGvqEBK4V8pmyM
X-Gm-Gg: AZFdTZdM877+2uuB+zVFm1dJyg1luFBJZJfOhu4AbZtr7ecNKnjDuSHswS0EzKQnUjE
	Z5U1PfqHhxa2jqWip4bzA/0EtOtI9X1UoJvhsQb0nbiovsZUWVagpBBfnB/OX4JjN6hwehFHHMV
	ZFhW1V+3jY7vhEfiMK3vG+bTWKo9I1MklOuHEuc6UKyq89mOFpeZuJNnVx8qInzJqKlC5tpEHsh
	D85SXspwThMgSDDLic4jFPKhWbbblAofugowFb4iru9JKuoZQcPdYg2TIxztBhkGjvCCbcPErKM
	m8ebeuWURKcLwpupYvOZehLkxQW6NVBx23/A9UXuxCk+no8cOesySuU+/whD9OtFH4jISSO2r4+
	stI4B2Sj7R+fVhitVOA9kGkvdgtAcan3Fgt+dJSbilBsKA6urpUgyrHxklZB843XSdcCtffBlYR
	7fZAY5C34HE2H7sMaq999TN7DwdwfK5VSnDMvlQI+nD5gTBhlNZHvZZbhqr0pMtZxkI1j/CKfIp
	eefSGHFn+OvxUkt0Fz5JXr7mA3n0uvokitRt2aHHXIYZEW8yJgfXZH82cJZIU37z45GAD0bLnBs
	HpClgYEBJxjYxn9wfWPk0bv3lzIm8qO4RI+Y0X6NVTyqhg==
X-Received: by 2002:a05:600d:82d3:b0:49f:e701:51c8 with SMTP id 5b1f17b1804b1-4bb8880f0ebmr826062765e9.9.1796206260656;
        Wed, 02 Dec 2026 02:11:00 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:59 -0800 (PST)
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
Subject: [PATCH v15 30/35] crypto: amlogic: fix hasher request completion and DMA context
Date: Wed,  2 Dec 2026 11:10:31 +0100
Message-ID: <20261202101036.116145-10-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021103_474326_108A1820 
X-CRM114-Status: GOOD (  18.19  )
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

Address the review findings on the hardware hasher:

  - Return 0 from meson_hasher_do_one_request() after finalizing the
    request; the crypto engine also completes the request when a negative
    value is returned, leading to a double completion (use-after-free).
  - Fetch the request context with ahash_request_ctx_dma(); the tfm
    request size is reserved with crypto_ahash_set_reqsize_dma() and the
    state/partial buffers are used for DMA.
  - Always unmap the partial buffer in meson_kick_hardware(), including on
    timeout/error.
  - Guard the request scatterlist mapping against a NULL req->src.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-hasher.c | 37 +++++++++++----------
 1 file changed, 19 insertions(+), 18 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-hasher.c b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
index 710dd413bd51..c8216de20784 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-hasher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-hasher.c
@@ -19,7 +19,7 @@ static int meson_sha_init(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
 
@@ -33,7 +33,7 @@ static int meson_sha_update(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine = tctx->mc->chanlist[rctx->flow].engine;
 
 	return crypto_transfer_hash_request_to_engine(engine, req);
@@ -43,7 +43,7 @@ static int meson_sha_final(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine = tctx->mc->chanlist[rctx->flow].engine;
 
 	rctx->final_req = true;
@@ -55,7 +55,7 @@ static int meson_sha_digest(struct ahash_request *req)
 {
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_engine *engine;
 
 	memset(rctx, 0, sizeof(struct meson_hasher_req_ctx));
@@ -77,7 +77,7 @@ static int meson_hasher_req_map(struct ahash_request *req)
 	struct meson_dev *mc = tctx->mc;
 	int ret;
 
-	if (!req->nbytes)
+	if (!req->nbytes || !req->src)
 		return 0;
 
 	ret = dma_map_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);
@@ -95,7 +95,7 @@ static void meson_hasher_req_unmap(struct ahash_request *req)
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 
-	if (!req->nbytes)
+	if (!req->nbytes || !req->src)
 		return;
 
 	dma_unmap_sg(mc->dev, req->src, sg_nents(req->src), DMA_TO_DEVICE);
@@ -117,7 +117,7 @@ struct hasher_ctx {
 static bool meson_final(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	return !ctx->nbytes && rctx->final_req;
 }
@@ -127,7 +127,7 @@ static int meson_fill_partial_buffer(struct hasher_ctx *ctx, unsigned int len)
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_dev *mc = tctx->mc;
 	unsigned int blocksize = crypto_ahash_blocksize(tfm);
 	unsigned int copy;
@@ -163,7 +163,7 @@ static int meson_fill_partial_buffer(struct hasher_ctx *ctx, unsigned int len)
 static unsigned int meson_setup_data_descs(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
@@ -202,7 +202,7 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 	struct meson_flow *flow = &mc->chanlist[rctx->flow];
@@ -215,10 +215,11 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 					  msecs_to_jiffies(500));
 	if (ret == 0) {
 		dev_err(mc->dev, "DMA timeout for flow %d\n", rctx->flow);
-		return -EINVAL;
+		ret = -EINVAL;
 	} else if (ret < 0) {
 		dev_err(mc->dev, "Waiting for DMA completion is failed (%d)\n", ret);
-		return ret;
+	} else {
+		ret = 0;
 	}
 
 	if (rctx->partial_mapped) {
@@ -231,14 +232,14 @@ static int meson_kick_hardware(struct hasher_ctx *ctx)
 
 	ctx->tloffset = 0;
 
-	return 0;
+	return ret;
 }
 
 static void meson_setup_state_descs(struct hasher_ctx *ctx)
 {
 	struct ahash_request *req = ahash_request_cast(ctx->areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
 	struct meson_dev *mc = tctx->mc;
 	struct meson_desc *desc;
@@ -266,7 +267,7 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	struct ahash_request *req = ahash_request_cast(areq);
 	struct crypto_ahash *tfm = crypto_ahash_reqtfm(req);
 	struct meson_hasher_tfm_ctx *tctx = crypto_ahash_ctx_dma(tfm);
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 	struct meson_dev *mc = tctx->mc;
 	struct hasher_ctx ctx = {
 		.tloffset = 0,
@@ -358,12 +359,12 @@ static int meson_hasher_do_one_request(struct crypto_engine *engine, void *areq)
 	crypto_finalize_hash_request(engine, req, ret);
 	local_bh_enable();
 
-	return ret;
+	return 0;
 }
 
 static int meson_hasher_export(struct ahash_request *req, void *out)
 {
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memcpy(out, rctx, sizeof(*rctx));
 	return 0;
@@ -371,7 +372,7 @@ static int meson_hasher_export(struct ahash_request *req, void *out)
 
 static int meson_hasher_import(struct ahash_request *req, const void *in)
 {
-	struct meson_hasher_req_ctx *rctx = ahash_request_ctx(req);
+	struct meson_hasher_req_ctx *rctx = ahash_request_ctx_dma(req);
 
 	memcpy(rctx, in, sizeof(*rctx));
 	return 0;
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
