Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E39E606A68F
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EyjH4eAA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SeVs61jO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Xftg0niid7Z1Y5fmX3OAv7yXFAkmd+YVRB1GJhhkumo=; b=EyjH4eAA1GCuxlirRtU9m/JyOg
	GHl39iFIyBCMDjDQ2rLtTcgSNsOpJtqsd5LkrlCWUCQezwN/fr72e9y2+Gjp4YbakdU4NOcQpKgsR
	ntznVXTJ7Sbv1m2Rp7/Tuz8/akCXi5urJPZ1gR6zucmDJdU/XXTPoTWqeRMFtO4Hes2fPwSykX71H
	baOPe7lgeHzqNtHBWfqpXzgB0fxquVTSA4Nu5f4vwnVjHCnsD+x8tQNZpED2cUOhg1sHi7FQ/XTpf
	GkxHtTrtUGtWnOThKb2kH3Q2GtLMfkHGgCo28GiCfeKBwqwdB9Qg+da7AoBtqzWs0uNvREXKN+O9g
	7AodxuhQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIy-0000000B5CN-2KsK;
	Wed, 02 Dec 2026 10:11:16 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIm-0000000B4nD-37u8
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:11:08 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so119672925e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206263; x=1796811063; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=SeVs61jOnHkW4ClMKRBh4IgAGsoFPev1copvDZ6W2S/oggq0rWzbCf78hMIlK2J5Hl
         8p9el2Cn+5rG3/Wll+g6gaCrbeU+VNy2fvkW9LzObkbfB9atXWNNe6SUr/kABz1HCJ08
         gJng6eENMlb2z5HNtK2RVvAgktNb0uSFsxHcbcvAURpUPm1C90Sn2zSVjMDb8pfPQq5e
         Qxnb2JiX8mr7RlZGyGMRTM1Twd8wOe0nlSG+nN8o7N8Aekn3nbfpRpBJOhmYT+Jr6T8H
         rAtzhNFtGgLRv8BxXURNZClCjve+eTEdSO6cv/pzqiGv4OnNr1sf65bYuDCJBzxWdxiM
         7ysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206263; x=1796811063;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mNQsxGkniVmVWT5MIeySYxaKfmo9T0IkQ2SZa3JGp8=;
        b=Z1WYH/zqrnXYER2yE3EIK/xfGuPW7kotUedKDt+mqhuDdB5IfyCCHocc2xO4s3XBNJ
         HWGj/3u19XDP7zNpH5dLSFxX6dyNdytCvQg31DopECsh5IndtipF8cA4K9nxSgV307RG
         12GIPY4kRRl8lOryvIg9s2htNLrwVDpBg18Veebo37YhXuMqXn3N0tef5sh6tCggcGMc
         IZNIMO+DS3gi+7XEmUUiBh62Tz0/I7z7bprMGTFilFm9ifBLGJjsY/CWm/FkxW5iGMIo
         a94LPItaSceyhrdjoTrleMWPj3pBAsJ2eLy829+TDkSwk+FGy1MDmR10+afyQrIxg6Zp
         h8YQ==
X-Forwarded-Encrypted: i=1; AL+hErHW+q7S8w5MDojpZs4lmusaO4Hqd0XxNCwSVVtsNDegLpyQ7uZLArdakwW/YwR1dCL1dV35tbP8+FcMbJky@lists.infradead.org
X-Gm-Message-State: APuU4Z9EhAjB9HctH3Sb4/BT5cNUM/v9dUm6vke3EXgTNkVpmcxVv8pR
	5q3Uw4PX717vbG01cOKkK9Sq0LJTytNUftKn/o995k5fcDMEAIkTGoEU
X-Gm-Gg: AZFdTZdkj38C9ktEB51h+OCZFoib4LZsqGmbfYa2VCEpFvmhBYf+DVtYNKIMCJ89JIR
	zbvYvwHG/kJ6e4LwxJLffU54/jJGInVgUNfks2KrkZiDjILBeVbyAXow+xDimODFaSiRT+H+Lcy
	d9Tx7rBrAQ6P2zEzde+oEj+vTaO8rmW98GigdIugPvVPzmQt5pJk0ePFSk0Idj9PuAr/Ku1viEu
	2g//ApbFkfoFNpYzthGs1FTtOELCp5+cx5ibG6wHTj4vnxxr5x6aLFS0VyeM4IGA7TV8lJWkkpU
	2gjS5h9a5dSpujY4lNLVoZXJ8KQOcfDfeeYdnR094nqI++OLiD+LYPTaysg08HgBw8jI2wgc2qd
	N5t33XdfUdP/whaDUTr5K692gwqL4dHHsAJZzk7TjFvYNYKOnO+kCFwsMCHVzJNu+mBV2JrfGSd
	Voz5iV3CH/sXPOHVXImNzt2DcovmCF61LQSTyp/v/rjTGE4s7lLEeVgWU/6s8wgCHQYkAxuXXhU
	9HetxjNon9k8eOPH1r1FQvSdt/kSvesZUu2a/XqvMDhAV5tEFU9SY9NfG12wyKVNqdNoP4QEPZd
	hJQC0zWkRcVkT5Vc1tN0A2zKioHMU9RvZD/zb4335+DQOw==
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bb88938a62mr798636615e9.28.1796206262628;
        Wed, 02 Dec 2026 02:11:02 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.11.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:11:01 -0800 (PST)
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
Subject: [PATCH v15 31/35] crypto: amlogic: clear algorithm pointers on unregister
Date: Wed,  2 Dec 2026 11:10:32 +0100
Message-ID: <20261202101036.116145-11-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021105_091209_7C136559 
X-CRM114-Status: UNSURE (   9.54  )
X-CRM114-Notice: Please train this message.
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

meson_unregister_algs() left algs[i].mc set after unregistering.  As the
algorithm templates are static, a later (re-)probe that fails partway
through meson_register_algs() could unregister entries that were never
registered, hitting a WARN_ON() in crypto_unregister_alg().  Clear
algs[i].mc once the algorithm is unregistered.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 drivers/crypto/amlogic/amlogic-gxl-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/crypto/amlogic/amlogic-gxl-core.c b/drivers/crypto/amlogic/amlogic-gxl-core.c
index d11319425d5f..a464a8b76211 100644
--- a/drivers/crypto/amlogic/amlogic-gxl-core.c
+++ b/drivers/crypto/amlogic/amlogic-gxl-core.c
@@ -212,6 +212,7 @@ void meson_unregister_algs(struct meson_dev *mc, struct meson_alg_template *algs
 			crypto_engine_unregister_ahash(&algs[i].alg.ahash);
 			break;
 		}
+		algs[i].mc = NULL;
 	}
 }
 
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
