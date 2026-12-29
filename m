Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9183606A685
	for <linux-amlogic@archiver.kernel.org>; Tue, 29 Dec 2026 08:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fcCcl4sl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=nj4L7xOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=0HlLblIIAarBgUDRnOMOuAu90AJPctQsjEKfNrT6j1M=; b=fcCcl4slLRFVQSzpOrJ4bEIa+a
	dK0PkCGDn+U/BD8d95X0XRQgAw3lG/wP/MtHqvBFTZpeT+w2J02liNxyN3l6Lp1y366AycVLSe7Eq
	zqq4osyo7+0WOF/ugdz6BcjWXg70KAtu4bla6lEOKaVn+9l2s7JzWWcg1+s7YGA4ifvpCez10ylKS
	4MWTRKiXawxTlVswd9MksyrQ+hxVJy43fg8zv047ifOJdOEkNXMhb8o6F7Q1VTyXpDGs8Gt5nV83s
	mNQwbIVQAZI+IOs+NF7gygHNelxndun1VcYzD3kFS/ecR6TLkvEz81EluiaGhSRnrswKW4WRMLsgD
	kbvObBjA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSsk-00000003elM-0URL;
	Tue, 29 Dec 2026 08:48:34 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiSsg-00000003el0-4BYT
	for linux-amlogic@lists.infradead.org;
	Tue, 29 Dec 2026 08:48:32 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f721f49a7eso33449225ad.1
        for <linux-amlogic@lists.infradead.org>; Tue, 29 Dec 2026 00:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798534109; x=1799138909; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=nj4L7xOT4sl+8icCJNh1g1MHyUBdbHOuMvxUkgBDr8RJ1fpH5/v7uIlg86yx0Jt2T2
         KsIMyQXGtCtFev4OpuINrriMLTGwPRIXmIypHudzNxNTn0uIPrkJDRRpi3F5QDW2ChvN
         5P/eGf/rPzqIbRwIYtZur1hgXEjos+1jjsMPih/rm3wpp/KAlONEMS8tNYf52kIoQQXX
         x+lOefe3jtA5olcNyYbj1XBCl+EfUs6AFoGtjBe989BNxYmPhe7sb+W1n8l24UoyyOPh
         J3bXQHyQg7z5gONfyqGncLtBa7VkQ14zPeneyOm3VbHa8CgeVvCV/BIrI0zYlZH2nY+Y
         85IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798534109; x=1799138909;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jRo8hc5pXUCQIgLG5BC1YRBATTx2/5V9iqi3huUPqps=;
        b=tI4KQNc7AvgWNjrv0PrNrVHAnUerFBAgnsdUl9+fEkx1AFMlXpQURE7D3Bck6WMTCp
         h9ON9S0H6PyCQ+LxID+V5u2U0i8TcsuPc/q42xMIEynWO/w4FMftJNwY/2domfdCNcYC
         AkxULX02nmwLwLDP5aQTy/p0cdr18nzpBxaq6QK1Y6QYd4GGq1elbiRyaLpKMZWCrC6D
         Tkyt7blOactYqYYtz2kFgrmPYSwY7WQc4KOG1KMWROCErHrkKW9qJmz2O86sJvoGeWAd
         M/ntnJWkSVI1NMaketErP/Ubhl+VU9LAX1JaLn3mF0aqFob/j0gWL2TQXP+pWM3z6m1d
         oY9g==
X-Forwarded-Encrypted: i=1; AL+hErFcFvzILIhNO77WyqvHOtbCH9iciFshRPg1K6EBqhtdp4QhdcfeFiIM3B2W1NXoxmoXsHs+7K/CC3wLRG6c@lists.infradead.org
X-Gm-Message-State: AB4q+uEm2w2aWp1uKK7WzWHrkxr6j8gr/IKMPw5LyJwoIJz54i133H0r
	Mtr2z9+zIa/j8uTnjx5Gk6vQtgzne5WXvUzQBdhrWwz8n5ob/9fgFGv1JzAaMRt+BC8=
X-Gm-Gg: AZFdTZdx2twVSAczqG/66qv+gXo0eEQVqbANBHKa6xnJF8ogB4WL/f3QmMAAhfHJ/4v
	dc388z3oUfSb/5PiMR+t6lpnNUOTyTnt8+ydcO+h8EWQM2yvasTL6Gk5iwC/IgPxrBzcMp9lOGh
	O1pLd5gsAIRP4+trjY5mUdVhy7cNGq4LhvdIVfVRO0MPjv1zFDatvh90XNcKT1pxF/OyLkaVjcC
	Yjwf1djwoBwwki+KaYAPTt3DNErBkHxieZQSeRzTqtYtoiUJIGCEwjbSsC0RPe6X1B5ZYofCfAN
	YyaYsWMO7U1M7v8JS0FFRRBZ9p/FxFKKrTaV5oJN7cMn8SHSIEgIGMFk7FJyh8TC9DZOU6DzoLt
	hQL9g0eup/leevPCgSsLaY26ldOkyVApb4lW45qZWsThgqOMKgZCXhkSpYeBs+1cnd0ExI9DxVl
	m9e+vE1yWHnZn6afD6fiF7AnjFRpT1ZwvumHbzWdEBeJB6dOyBw841wCvNTidC5rousOCwBzq6F
	jW0UaL+eSEpauLzG16hy73rr4bhiizLvWMsF2nF2EOM7eOgJU6OBHaqX7ds2W2NRbfjhbKJO11q
	yeRfI4E8uZukfe5hOpZo7W3w154k25txNAeBnOLHbIHNS5CdBmWLUhvmowjQ/pZ/T4da
X-Received: by 2002:a17:903:950:b0:2f7:6c4b:d629 with SMTP id d9443c01a7336-2f7723f39camr166136265ad.70.1798534109464;
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
Received: from localhost.localdomain ([2a01:e0a:1264:e140:4d18:9bd3:e16:ab6f])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm84065465ad.15.2026.12.29.00.48.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:48:29 -0800 (PST)
From: Jean-Michel Hautbois <jmhautbois@baylibre.com>
To: Corentin Labbe <clabbe@baylibre.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S. Miller" <davem@davemloft.net>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jose Nieto <jnieto.alaber@gmail.com>,
	Alexey Romanov <romanov.alexey2000@gmail.com>,
	linux-crypto@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jean-Michel Hautbois <jmhautbois@baylibre.com>,
	stable@vger.kernel.org
Subject: [PATCH] crypto: amlogic - Fall back for segments the descriptor cannot hold
Date: Tue, 29 Dec 2026 09:48:19 +0100
Message-ID: <20261229084818.254853-2-jmhautbois@baylibre.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_004831_059879_5A06E4C7 
X-CRM114-Status: GOOD (  13.47  )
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The descriptor length field is 17 bits wide, but meson_cipher() writes
the whole segment length into it. From 128 KiB on, the length spills
into the next bits (DESC_LAST from 256 KiB) and the request succeeds
with a truncated or untouched destination: an in-place request returns
its plaintext. Hand such segments to the fallback.

User space cannot reach it: AF_ALG builds its destination page by page,
and cannot select this driver since commit 7524070f26d8 ("crypto:
af_alg - Drop support for off-CPU cryptography").

Found by checking each request against the CPU implementation. On
S905X, cbc and ecb segments of 128 KiB and more mismatched; with this,
all sizes match and the self-tests pass.

Fixes: 48fe583fe541 ("crypto: amlogic - Add crypto accelerator for amlogic GXL")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Michel Hautbois <jmhautbois@baylibre.com>
---
Jose, Alexey: patch 11/35 of the v15 series [1] fixes this as part of
the rework, by capping each descriptor at DESC_MAXLEN. This patch is
the small fix for stable. It conflicts with 10/35 and 11/35, which add
DESC_MAXLEN next to DESC_LEN and remove the loop it touches: keeping
the series' version resolves it.

[1] https://lore.kernel.org/r/20261202100714.115460-1-jnieto.alaber@gmail.com

 drivers/crypto/amlogic/amlogic-gxl-cipher.c | 4 ++++
 drivers/crypto/amlogic/amlogic-gxl.h        | 1 +
 2 files changed, 5 insertions(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-cipher.c b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
index d78815b0547d..3e30a6442c6f 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-cipher.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-cipher.c
@@ -8,6 +8,7 @@
  * CBC and ECB mode.
  */
 
+#include <linux/bitfield.h>
 #include <linux/crypto.h>
 #include <linux/delay.h>
 #include <linux/io.h>
@@ -44,6 +45,9 @@ static bool meson_cipher_need_fallback(struct skcipher_request *areq)
 			return true;
 		if (src_sg->length != dst_sg->length)
 			return true;
+		/* The descriptor holds the length on 17 bits */
+		if (!FIELD_FIT(DESC_LEN, src_sg->length))
+			return true;
 		if (!IS_ALIGNED(src_sg->offset, sizeof(u32)))
 			return true;
 		if (!IS_ALIGNED(dst_sg->offset, sizeof(u32)))
diff --git a/drivers/crypto/amlogic/amlogic-gxl.h b/drivers/crypto/amlogic/amlogic-gxl.h
index d68094ffb70a..7c403519a43c 100644
--- a/drivers/crypto/amlogic/amlogic-gxl.h
+++ b/drivers/crypto/amlogic/amlogic-gxl.h
@@ -26,6 +26,7 @@
 
 #define MAXDESC 64
 
+#define DESC_LEN GENMASK(16, 0)
 #define DESC_LAST BIT(18)
 #define DESC_ENCRYPTION BIT(28)
 #define DESC_OWN BIT(31)

base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
