Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1678D606A69B
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iZUueyOH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=KxDn6xUS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDsfTzOa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YwfuUnPPJ73Od+XLY3+FtDw23NI4YRWYjoV2FxGVsp4=; b=iZUueyOHbDWAOFX8qk6vk6RMhG
	i0Tb2+kuNu5qZJPEew10BM0ut94Mm9Q55vjMxsBx4LriJW+bVgcgK3Myfk5nGtbScDbVH9kRCgFrU
	/RgWuLkwU20f6pAVvCo8KgEosQC9YGJZMkKLBn0dgVwxIjBX7GjeoP7CCLII/oW96k3C4CV6jDe+8
	VQPvOb9C8rmF2Y8d8TnM4nR5KXsUtIVRDy9B6PloBu1elDvl5x2p40v33ZC9bsjLTdnakkAdst39I
	GCd4pXna8n4fCdTLymZhEgKiC9DTWuJK1FGPxyZnccEXmfvsUhFuYmpHlFh1TdHPRrBR1cfn41u05
	Ud0XSCdw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhJ0-0000000B5Gd-0yoU;
	Wed, 02 Dec 2026 10:11:18 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIt-0000000B50E-3aHA
	for linux-amlogic@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:11:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=; b=KxDn6xUSMaDmKUJDTXbWo5YjZU
	0FCbS76xSZ6a3YaxosNjxpsN25gPBya2u7aE+r3mFoV3h+q6kAsuyhFsYOsCa5YjXjA628xHSNWuP
	XBSKNdatrp9wnVyAsrbm5/0oB7uQ8smLmMJHQJJh7dy139YgLgvhPU4Sta9j0omw7L7GzJG1x8zSG
	0vjAcFMkROWMrWXQUW05SeEKMF83dN3LQGNS0YqefIC9bwppK7em5NaunAzPELSFWk4FDE2Nnj1l/
	S4HIElKsbSEES1C/80s2WZ8VUvcko0arj8GzdfiPq0760jwzLOBq2pQszLNeRfx9HF8RpIRN8Xgiu
	TWI7OP2Q==;
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIo-0000000C8h8-3ROM
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:09 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-48e20ed3b9dso11455814f8f.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:11:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206265; x=1796811065; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=jDsfTzOa5tEtUbHUYX+MxSIt9huNie2ESZ/hvatx9G58rsgoVurv+KnHj2rLezEQY1
         COyIUsw2Knd2KqzinaM2feHCcDiEjJQP4zbqlc2iu3XIVnPXZibUSBn4HM1gC7lFx1dl
         Qc9lTDi6iZsQKdLw50DJUXd0/u9nGBJ2QVI9MwnvEWqkqTG+4kelbL8WGIJZm/LmEU8e
         uCmrWyjItI0pTCrgS+Cpq6PjCodILjCrLxzWIIjh7v6b2TR8T1EmCWD8XgItmT5xuvYs
         J6jx/9FrtjlXeyW6/r1Wzt754bBTGHF+zonfZ2iPtiG0I6oNPDLl2/2SzKsiXkrWmIrn
         UH9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206265; x=1796811065;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yIuPrbsLFy7p7xm+u5CDeD7LNPVpr67XqN71w4TASpY=;
        b=MGmb0uNIC2h8SXV0mvjN6hA35ZnLOILdj0D/Y8uhHGCEjPOPrPwgGiZa1uzC3TkWL+
         6tG/sUMhyqgaeOi1481uYxHS4CuYPDoROZPC1+vPO49NEcuqsSZnPXn8JiJ3YzPX7onU
         UTC/nc+k/R4sH/0fmWuuNrtyVedBMQ6LWmMDoh+4QLNVnWZSvp1YQJt6MVPoCZDmuZyy
         eOxcP9VEBdRjhYKX2J8nElaAPRJEw4t2Gyu7fy/Y95+O+WLGvBhab9oQTEbyhGLxQ1jf
         JfMg8YWtbPZeFmoAV/LK7oFJLHTfXS1/QIM4QKXBPv4QQrZk9Ufp5r6xYsAZxd8qEpCL
         aayQ==
X-Forwarded-Encrypted: i=1; AL+hErHISJJ2pS/Vc8rs6bcStgm3XPByP5uueT1xi5YtqyNLbGkHt+ZT4H1X+bZOvFmn+HbDTrBTXZXBDxD8wXr3@lists.infradead.org
X-Gm-Message-State: APuU4Z+MJWzp8yh6FGTWozLoSibN+dtRIXaKf/bR2hBh/ycuqu6z6cK/
	iePYnQZKYFyc++50rCrldWSw2UucWuBIi3hToyuyGTaUPXUFn74s2Mgf
X-Gm-Gg: AZFdTZf/sMUl45Kjp1jGYQLOPtk8U73iJ2nAWkFK2mZTHAFZ6Op2gXBULx1asH/oW5a
	91XYs+/yqadyO7kgJaOqxKjXepXpInhkxX9BdnQS9DIjSbgoLbVfEA89K2ru9NaAFBcJX+KpBzn
	b4+VuAopvVlXRXwWw+7+GZdUfq5O7VgqSsqj3lJIj2l86Wyf6nf2dTnGbgRXgG2hZ1+0CesWp/3
	i4U0nZcgfkIMZr3YX3m/d2kt7Jc3OOifsg4uzxkWeE1f80jYjGU5c1mtpv7ncaq/d1wYf4dhcLW
	xdXb0g6QFWBkII9svzt4IAQXQOVhRDXwa5szOAA+/43FLtladzbtJfMfr3PIsBYbk2DbzwdyMDS
	6C3b+I19qe0y2rab9by7t0wbksxKrKKfSCJPuYnR6o4SA9AZFOZAK/Z1ew77c5aN+ysN3Ot3UcM
	RizxwiAQUg7dt3XYscJDhPELblcNTOzZhomN2xmnXfeRh76eWfqdCFlL1mF02eCSNJpGrttJYQk
	cIMeTenlLrc0FdV4AQ1FpUahtbAtYbtL0EyDh6OI6OYgpwTNhMPNNKVGtIwgEsD9D7SyliOVwgk
	adP7Y+HcSjfNXRuENPFpPvxo1tXiDDi5jZMLfaM/trYzCQ==
X-Received: by 2002:a05:600c:4f42:b0:4bb:5c5c:8130 with SMTP id 5b1f17b1804b1-4bb8881c726mr1006798065e9.5.1796206264797;
        Wed, 02 Dec 2026 02:11:04 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:03 -0800 (PST)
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
Subject: [PATCH v15 32/35] crypto: amlogic: minor cipher cleanups
Date: Wed,  2 Dec 2026 11:10:33 +0100
Message-ID: <20261202101036.116145-12-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101107_045695_DC6865DF 
X-CRM114-Status: GOOD (  12.46  )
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

  - Zero the unused tail of the per-tfm key/iv buffer in meson_aes_setkey()
    so re-keying a transform with a shorter key does not leave stale bytes.
  - Make meson_handle_cipher_request() static (it is only referenced from
    the algorithm templates) and drop its declaration from the header.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 3 ++-
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 -
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index 53fd339ea7d7..e3a0b75c7daf 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -378,7 +378,7 @@ static int meson_cipher(struct skcipher_request *areq)
 	return err;
 }
 
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
+static int meson_handle_cipher_request(struct crypto_engine *engine, void *areq)
 {
 	int err;
 	struct skcipher_request *breq = container_of(areq, struct skcipher_request, base);
@@ -482,6 +482,7 @@ static int meson_aes_setkey(struct crypto_skcipher *tfm, const u8 *key,
 	}
 
 	memcpy(op->keyiv, key, keylen);
+	memset(op->keyiv + keylen, 0, AES_MAX_KEY_SIZE - keylen);
 	op->keylen = keylen;
 
 	return crypto_skcipher_setkey(op->fallback_tfm, key, keylen);
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index 9c3df0d162b9..e76576f05271 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -219,7 +219,6 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 int meson_cipher_register(struct meson_dev *mc);
 void meson_cipher_unregister(struct meson_dev *mc);
 void meson_cipher_debugfs_show(struct seq_file *seq, void *v);
-int meson_handle_cipher_request(struct crypto_engine *engine, void *areq);
 
 int meson_hasher_register(struct meson_dev *mc);
 void meson_hasher_unregister(struct meson_dev *mc);
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
