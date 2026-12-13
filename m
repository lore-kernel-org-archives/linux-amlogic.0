Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05A06606A68C
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OsFd1lHH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=UaANgjjJ4cPgzIAbfaq8SXqnMCscLndsn7qyKTZZ7zA=; b=OsFd1lHHVFys17sTwt8xasfNkj
	wY0fgvQvLqft68PfhOsLOuYviFzF/EyDDYdjU1MWjV9UZhqBZvQ/Un2+mBsQyU9o+7mkcuAtWfUiR
	9aTdalh3J/2LW3gFrA155K1EJMAxyndDTS8yxeVR1TUOxKn+BvpaaJ828SPPGOyjBVPhueomsN2J0
	FsgVyyKlAATXGdURFvdfL+lCO1jkTT9qBvjQBaPW92pG4ENjnkOSQ4OiyHtaVBhlxQLxwFtzyqLAy
	cJUS+MukDVCSFWRBydxthRg7GyTG/SMQUYnIZ53/85MGN4h0F71xlv0M+SpxnZgOwp+xvn5jLZxFc
	Xmq8I6EA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgST-00000004WvL-2ssz;
	Sun, 13 Dec 2026 10:05:33 +0000
Received: from mail-wm1-f51.google.com ([209.85.128.51])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRi-00000004Vcr-3RJO
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:53 +0000
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so27726885e9.1
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:46 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156285; x=1797761085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v+kR2qnNxLT1aoW0eongongq3PsthQbYu/MNujujT48=;
        b=2FNehnSuWOUiZyd8vyo77R0WZLim/qdiCXCGCb/tPfL8wggbxYrGwaiGpFYANV2l6R
         EvBUugqELhDAvinkEHZW0cbGP4b99LsdwVz7hogGdewhSGapUetvdbhiA+NABKb1khNX
         8S5m+mTEdpuoQ0I5MXv+uqYpZAio9QS9cakH1ttB4xoMqvJb4Dy5auPwp4QPFM+Z1nJB
         kpWQek9sN5gvJKesC2TVxQl3PU/34LvJ5lmbObLxEBQkpvSMCPQgEsGBWrI5NkrGtRd8
         b8TngNGUabUSuPF6paIw50ixOOFwVSIwDiYjfxfndmyUuMBZOH2Mq7nuz66g18L6aPMJ
         J4kA==
X-Forwarded-Encrypted: i=1; AL+hErHqvtASAX6/fYI/TIMKqwjhwOKyVYmjKOxpc6EKdH3ckDj9VkE2dhe5Yf8yfx99P5JWYT51fys7KtiJskeY@lists.infradead.org
X-Gm-Message-State: APuU4Z9b0XxudZfTARGSYhpZgsIGHByAxiR+Ku0iD3IYfMw7fjJcakAI
	X7KkLwJimGMqmk7ZvDXUZ0jx5VC3gyunYjqkdA0dVnik3id8jnAfbgXe
X-Gm-Gg: AZFdTZdvJIXjVBnOBA4xOQpsnScdzLMXcfag6Cb1/RwhlAF9NV33TYLg345g6slsHj0
	EspLt8MFTRCNKaoDZyw5/CgQgkfkcKOw2YfMP4XD9Qnh8BVoOb8cQhmfWOs3ogAgJLsDFcd3N+S
	fZxzCaK5MWuZWADNIuPqjE79jKxXPua+fyg/fNXRVnxFQ75IzWN5TfqSnGhVZUA0LWeYd+jTyVC
	NfADpzKn1zMPL8LKVQcaQyqlfo8C8tKgvRtI/pdv6J/BZsHEwuD5OHR4G5cxdCnnaw9jwHWzBe9
	DIjWD6g1vSsFzvH7C9idwXXCi1ijkhRA5fgaRZkquUj+A/4UGo9pZj6wT5GtwGBOc2S1U3dUHnT
	xMLxz7tpOLxpD3lMq2BFqTobMb/zK/Tah9dKnnmqz1gL7793Lj1sS8RSYV/G9WeNW0rhZcwcr9T
	vs57EJNySAsx6GwzoJtb0i5OnbDflBzyURGBkuKYt7BYKeFo/PRNgnnggigYeBEPrsOHuQasKa7
	bpjsNlhr2pV+ARH8EbqsAezdbHN9RPSetqXwJ1H8ycvEB/rjhwhG8ZppQ5alyTY4Y/CovFgKzP1
	DzI6slAbZwQsFgbgAQWJr1qf/YQOicV+f5FkVgXBz4Wn1U2rN6EDLfDd7+pZxpL0wll507lOLyK
	1HwOxrbDTDddYT/cTvAiZxI85
X-Received: by 2002:a05:600c:3b09:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc368d1299mr57301385e9.32.1797156284932;
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:44 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 18/22] arm64: dts: amlogic: t7: khadas-vim4: enable HDMI
Date: Sun, 13 Dec 2026 10:04:17 +0000
Message-ID: <20261213100421.907799-19-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020446_979909_108B06B9 
X-CRM114-Status: UNSURE (   8.78  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.0 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the HDMI output. The display allocates its buffers from CMA,
and the default 32 MB is not enough for a desktop, so reserve 256 MB.
Keep the pool below 4 GB, where the default CMA area also is, so that
devices with 32-bit DMA masks can still use it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..7409f3b51d89 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,15 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		linux,cma {
+			compatible = "shared-dma-pool";
+			reusable;
+			size = <0x0 0x10000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+			linux,cma-default;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -475,6 +484,10 @@ &uart_a {
 	clock-names = "xtal", "pclk", "baud";
 };
 
+&vpu_hdmi {
+	status = "okay";
+};
+
 &vpu_thermal {
 	trips {
 		vpu_active: vpu-active {
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
