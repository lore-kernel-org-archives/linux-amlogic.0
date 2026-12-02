Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63F460A260E
	for <linux-amlogic@archiver.kernel.org>; Wed,  2 Dec 2026 10:10:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Tv+5dyNf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XVSvkr5/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VE+w/aVoosnr+z37JorPht1LPGkvLQ1LjhtNPHszZKs=; b=Tv+5dyNfC33HPfca2LE4Hj9P7e
	c3522vHYsc/zfLcsjswxY/2qxS1FAlN7PpPQKDDZsYoo+Wc2bogAaILORcBIhL82EG7vcpweEmQfe
	W5gHd/QZJ0iQHRElzIRdA2ZFufv6PT1M7iRUqhQVBiyGDpPjboXnsohOVLD4Hjg5Q1oiNTDKPP1QK
	eBPOv/EDEKI1yfjxbd1Xy98/gq/bjD//g8zMkPgivvGGTc3j6bVFCO9ZCViNznNIHh78Gse5AowaE
	GvfF3Z2jV/LQqSulMVDBZSIxkUt2gRbryjv24RCq3rHc9QAXpWhxKyI1jfs7xrd//d3g1w+f/700T
	yvfEvqZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIe-0000000B4ZW-3hR2;
	Wed, 02 Dec 2026 10:10:56 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIa-0000000B4Un-0dz7
	for linux-amlogic@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:55 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-49d05d51553so87773705e9.2
        for <linux-amlogic@lists.infradead.org>; Wed, 02 Dec 2026 02:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796206250; x=1796811050; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=XVSvkr5/PjNyEgl1AUG1deK2/FFCvhDEQmqDL9ZfXI36kciCiwBU0Wi+c01B13AK5w
         t2p4WdXlUmBVPU6PfwfaGOEUQuCZ4/FWpPNI3YXb4zKUcLVzAUsLTbBm6MS/NjbMM4VO
         /ByVNpS6r/6qpXU2Pbj6jPbmlgHYB74qabfuecMQALmPzCl9Wpimq0/BbON+13iiRhBJ
         gdCI3f57fjMzGappAFDcU0YX4GUauSjYK2O/BaFnadobIX4xXsd0yXhm0QiSAXmDOGjy
         DAbVv2lu5HKi1LRX7e1xAvLizODdpnrOKa+5MEbhl8LoI3JpFAxH2A/1M1oXbXB/h03N
         /gMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206250; x=1796811050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x7QERv6O6xClTcnn3UarEcjjVdXgVf+BDcwDFmcal1w=;
        b=jBTuBh+ydgz7nZEnMvurT4mhcqiFBq/vLOYx7iY55Ap3gXrGoYIoHMcQ4jiRGNwIV1
         EC0/iyG/TLub7kX4XkMw09316gjQAjt9qURVAUClggRpl555Av7HR8kMpVszNahScwdJ
         usxHlV74K/YTrKgOof0N4TmSqay6lYO2kRF5+Q0w/2KmaX1A1db0kFNSwVVKVvCPjNEB
         vJavpw9yf6kiCaHeNzxCtcTRp/AoZldYpKCGRGxPLn1c4uiPjJ5yZKvWdmJc2q5DKDjw
         /baWCC16E3RokPW8pi0abE51aH8tmWyxY/dLVJJwNL8dUHhsB83/94G9tWWEWi9QytpX
         V4ew==
X-Forwarded-Encrypted: i=1; AL+hErGWPjxxbDF8Y6v97HxhRM7u4H0hU1hXsNbhK5JTg4nF0h5OLdbZr9HbxAJIGE1PW1XuacrPv4UZach4iLXG@lists.infradead.org
X-Gm-Message-State: APuU4Z89gDNYMzG4GzgAz5zmCBQcuKX5wD6fEo5wUZvW34p2kBhpqttp
	TkjBhdIkEAjThkdu4o27nEHZdJl2skRC+InH8bMov0P9EjbuwQMnL7Yu
X-Gm-Gg: AZFdTZdstx64cOV4YTD1nIgenx4mZwRWaeUmNGBm6+f9geBpEcXkm/Cbpe8s4M1Z2Cs
	+tYiEQTMgn2fpUDA4C5EHC2o27JQyN3q04JIAA/eKKCdbhrDNeBP+JtxiWARBQHUDcurwr8DFQW
	ftIvhyPop/QQPU+T/hcg7xhAIoXBDKSEjk65S7FbkCMbru5XqYUV5gxkBDOP67nxE5EXve3gYNy
	kOwZXzU02BAt5WZQYOIyDH6Y55CwlfQSAb9lKIv2ubUSw5wrKSwJEG/4HLyAM6sZ/x8PQvA24G2
	koID5X8eB6Vs+ipg+mQoU10qPFGu46kgoPCIdk89E9cz8ie0YE+d/CKF5faGYRiE/GhjaV++08W
	tJrG7jy6MB6+5cRUTj+dJhsD2hLRCyFAby2gR4HvGCyl9tib07h40II7ZV51mUufjU1ixvsBiKX
	IT+ToPvyH3Z3Xks3gwlUgVrDjW/YvAybnwDeOOqd/+GqOn74f+DdIoz5rz2OyI3kVzpW2E7ltQ9
	mj7RBhbQyHUGVInyePpjC+seAPQ2MTBRRnbd1cyFw4RsD5ti5pv9jXFHUwqMJDUrOGV+qXpsDmK
	q1+KTQ8H+tPtD2bwkxwluUU9x16aagXkvsagJ37mddLPAA==
X-Received: by 2002:a05:600c:4f4c:b0:4bb:8503:69f4 with SMTP id 5b1f17b1804b1-4bb888097a2mr952199365e9.5.1796206249826;
        Wed, 02 Dec 2026 02:10:49 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm899268965e9.0.2026.12.02.02.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:10:48 -0800 (PST)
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
	Alexey Romanov <romanov.alexey2000@gmail.com>
Subject: [PATCH v15 24/35] arm64: dts: amlogic: g12: add crypto node
Date: Wed,  2 Dec 2026 11:10:25 +0100
Message-ID: <20261202101036.116145-4-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202101036.116145-1-jnieto.alaber@gmail.com>
References: <20261202100714.115460-1-jnieto.alaber@gmail.com>
 <20261202101036.116145-1-jnieto.alaber@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_021052_255575_B07565D4 
X-CRM114-Status: UNSURE (   9.33  )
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

From: Alexey Romanov <romanov.alexey2000@gmail.com>

This patch adds a crypto node declaration for Amlogic G12-series.
With the Amlogic crypto driver we can use HW implementation
of SHA1/224/256 and AES algo.

Signed-off-by: Alexey Romanov <romanov.alexey2000@gmail.com>
Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
index 3135566df880..df1383f86366 100644
--- a/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-g12-common.dtsi
@@ -1742,6 +1742,13 @@ internal_ephy: ethernet-phy@8 {
 					};
 				};
 			};
+
+			crypto: crypto@3e000 {
+				compatible = "amlogic,g12a-crypto";
+				reg = <0x0 0x3e000 0x0 0x48>;
+				interrupts = <GIC_SPI 180 IRQ_TYPE_EDGE_RISING>;
+				clocks = <&clkc CLKID_CLK81>;
+			};
 		};
 
 		aobus: bus@ff800000 {
-- 
2.47.3


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
