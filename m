Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B444C60A2624
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ra7WEsTM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PIdW0raY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=SrVmqTAYEv3ekVC6h56EVk9w2PMv/aazl5vRMulBP9g=; b=Ra7WEsTM2FR7Sq+e2M0gAaIBF8
	8GYrtEHilApc9cplU/S38WEyIW9hH5ChFAdkqols+9YWM4M30FNveOFLBCLTVwTHUafll5cqFR7RN
	ND3is1KDxWJdxOh30ohOWEBo5DNG6pW2j0mW5cF2RtViO1LGjX0KWndzbl5h26j9wsm0EuvilMEPy
	/AS9t5RNBhP9OtSkoQx48c1hUaqz2MxjbHqi9SDcCTm/L6G94/JeKlDRSL9DUo56PBdNm3KfSEolj
	qAWtMx6nmgUFJPjZwNdY3fHsj0NU32Gnuwerof9r5Vd0vMqcEOhWglsHDgVHixB0cDFdQgcrCTHV1
	ninOyxPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIi-0000000B4h3-2laV;
	Wed, 02 Dec 2026 10:11:00 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhId-0000000B4WG-0TPj
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:59 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso117826955e9.0
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206253; x=1796811053; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=PIdW0raYKOJL3ASe9wESQm9mOarbZqd+283FW59hAtQmgjjwjTD+sK0PWbi4wapiy7
         mSBbg87S35fIHo5dqgJMnve/oaaT2U0NdP/FcSZCkIOT2QXLpmlOVfy122bJpzyM7s8t
         0S50WtISZsfsyQT0vyRt6S1vAmyeU921vYm9Cj9EGGDqtfoQA5lHph2s3bC64sowmFbL
         UmD/32m03Dq+jo/jrHbXSkanWcnTezSMmQwJKHQRF5lvOYqJYl9IxA8SviV99b+llpzo
         E/Kdlf/qWvk2YLTeIYQ7D2lnwxpMWEgXF5IfyCfbnq+pJUveU3CwFkoOQ3DFtwWrAExL
         h24A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206253; x=1796811053;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X5YVvV6vHMcU5kHSKr3HyFQG5tHJwE0SH4iS9jSSmfI=;
        b=EKTMjD818YbohN3NpsxVLkW3gEAL7ETg9diM7wz1V03Mpq7neBJ8v3xA+RB7oe8c06
         bnGf/46bB1T2zgy3n0gABGh+xJxO7UAFX8Z5CKqyV75Pdww1+yAerJvolkntEbyYDXjo
         pt/KQhLVptSFDwbBmXxswu4RQ+MAWXjzvfCQAbzQtCV1uAHs0IdR2wdYNr+DypXIaJ3d
         1GGV64JDz9WQE7pWcNYRSh+XgKPRNY3Lccauyn7Mms3+his+vDv8trgOQMYujWIjXnuh
         Bvy61OggVBV+mPwxbJI+RcR6s+0R5bi8jUnerTXm6+LtWot4xBHtNB0ozFKrZPWbB2rh
         BgXg==
X-Forwarded-Encrypted: i=1; AL+hErF/JhzUy3ebgddrarPw4GRYoAyDkOR7D6vSD9gxZAVNeFcgsz5HVWxjMcXUnElQDf21/ITQ7yCg89Ns9qQw@lists.infradead.org
X-Gm-Message-State: APuU4Z/aEHGb1Tk9wqZWWYzuVelW7oV/7P7DSHzBODEX0jw912p90m1i
	Zvl6lxSc54uht/6OU57WUBL4FVgZPfSWlIfQRW6QztrDH89hS8yuD6qr
X-Gm-Gg: AZFdTZeECf5Bnalhgd3tIJMC3gcRXtS55jAGCmkKxgzikgXhdZXfw7Kf7unlDR8CxuA
	Pmye4XtrMRxprImev8/vx5kNxv9WrhPYQFO8vMukwfu/K4FFj4PGtokSHVoIIyujQSqrBeBOeWs
	ROthQWLTzCtJGXJcd8x71vypbCF9Jy6wwzYXPQ+aBoyqFjphDAP3ELrnobxSGRyAtzOq3tXhacR
	vAvSTtXslO7ACGRaOoCqnXOao2iyQkUDIxWoRsuxax3gGKvEMOiH8dctTIwpKGAIos4qaJ5i5Ch
	CrPEbTxB2GvezKQoU+NcfvwKDFF2ccTov1rG8SIyvVeF1dWNvkPrh9wCW8uj2GBanvEw1iAVPVV
	nZuSg/g3SaaoX64mQQzkbwXzar14lD4R8Jgq0u3/hIKWXFYh3Yo9LBY5bjwiygTSKHv5KsRKqyX
	1xACnf5FGpFHwgUkVW/+XVfR8HGie3VOLLqc6YT229SMuypPF0dldaTSyijCGQIRKdRn12gA8KA
	xrYjsv5XyTNkPjqJUZx8LCbYIp3BI3tf7cqszhYN4L08AUjxytdiP/2asmlkRt/1Mr/PINadPLi
	Vo/8/598iI5POVO2alXmS/vFmu4elmcPQEEIIvx8B49Mog==
X-Received: by 2002:a05:600c:468b:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bb888160c2mr841007545e9.15.1796206253209;
        Wed, 02 Dec 2026 02:10:53 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:52 -0800 (PST)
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
Subject: [PATCH v15 26/35] crypto: amlogic: fix probe and algorithm registration error paths
Date: Wed,  2 Dec 2026 11:10:27 +0100
Message-ID: <20261202101036.116145-6-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021055_201081_3C6F6BBA 
X-CRM114-Status: GOOD (  15.18  )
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

Fix error-path issues found during review:

  - meson_allocate_chanlist(): propagate a negative platform_irq_count()
    (e.g. -EPROBE_DEFER) instead of replacing it with -ENODEV, and unwind
    the
    channels already allocated when getting or requesting an IRQ fails.
  - meson_register_algs(): clear algs[i].mc before calling
    meson_unregister_algs(), so the entry that just failed to register is
    not
    unregistered again.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index 8ce3f6640753..c11d7d8250ea 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -106,7 +106,9 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 	int i, err;
 
 	mc->flow_cnt = platform_irq_count(pdev);
-	if (mc->flow_cnt <= 0) {
+	if (mc->flow_cnt < 0)
+		return mc->flow_cnt;
+	if (mc->flow_cnt == 0) {
 		dev_err(mc->dev, "No IRQs defined\n");
 		return -ENODEV;
 	}
@@ -117,14 +119,18 @@ static int meson_allocate_chanlist(struct meson_dev *mc)
 
 	for (i = 0; i < mc->flow_cnt; i++) {
 		mc->chanlist[i].irq = platform_get_irq(pdev, i);
-		if (mc->chanlist[i].irq < 0)
-			return mc->chanlist[i].irq;
+		if (mc->chanlist[i].irq < 0) {
+			err = mc->chanlist[i].irq;
+			i--;
+			goto error_engine;
+		}
 
 		err = devm_request_irq(mc->dev, mc->chanlist[i].irq,
 				       meson_irq_handler, 0, "aml-crypto", mc);
 		if (err < 0) {
 			dev_err(mc->dev, "Cannot request IRQ for flow %d\n", i);
-			return err;
+			i--;
+			goto error_engine;
 		}
 
 		init_completion(&mc->chanlist[i].complete);
@@ -169,6 +175,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.skcipher.base.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
@@ -178,6 +185,7 @@ int meson_register_algs(struct meson_dev *mc, struct meson_alg_template *algs,
 			if (err) {
 				dev_err(mc->dev, "Fail to register %s\n",
 					algs[i].alg.ahash.base.halg.base.cra_name);
+				algs[i].mc = NULL;
 				meson_unregister_algs(mc, algs, count);
 				return err;
 			}
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
