Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921A5606A6A2
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rr2igL6w
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uzjd4Sep53mfrdDfSnb1r0QTXB819tyc84F3JmO8ifc=; b=Rr2igL6w5EsDqZMNf699sz/1R3
	HghoboSLK5Fq0wUU/IXZ25TqXyPHChDV+/lwnNLhy3SXykiTfEoOL5HCZdPJ9p3lun3s/bV8ywRJ9
	/XL6u9GKdSDJzDaAXzaazqrNeuq/DvxWlsQIiK/D6G4awpLeyawHbSyVv6C/0O8EiSwrcOOKe40cc
	LFXmgwRTj9/txQIK8i0ngJmSZ8rvldE1rdkoc40mKTwOp7vRGCD/rl9JRhFqh5JS9GfOssfa0HfNW
	bQsrGycD49TTnQ+0ePt+BE7TBKStjEsZ/PGrQ1D7+IQz6hsJpJBH4Xt/s1ki5Ptm9JVRbvynr3Wo0
	U3T+NY2A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSB-00000004WGH-0Zx4;
	Sun, 13 Dec 2026 10:05:15 +0000
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRX-00000004VIu-3V9u
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:36 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc35989ec3so8354765e9.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=mJ5cHghyHKlccoAZolljNKocvIOu8fI2d9oKhBRy7/ZRcgvMYSrIeqpI+T4LlurWmw
         zIXONrmRzOhHGeMnvdu4yrn+luyi5ywZ2c6Wc3VX2h11QGqxLXwgtcvK5KmZrIsryA1t
         P1HKU1OgVDzzKTkb0U9pLj6SPd03zQdpvzPP2CQHW+l+y7G2p53M8RUF52p7SHM0PBFz
         7KPF5w39wSZvng+sGoNjXrkf7RB8XV90Wv2Wqx70+JAAxnCWGbnKcSRDXN9EzhHCsfWJ
         zfQTBzP9DqscJA2V2ADZxWiNAQ/HOrPxkt86l/ts1WK8GwrBwBdYw9E6IXMWJFCeUNTA
         OMJw==
X-Forwarded-Encrypted: i=1; AL+hErGC/3hSbT1CU0+4Ds3ppB2xp/pP0RFXeWBSY0CKsmk9mMPbZA6HSb5//5uuYLBA8qqtbCy8vqMgb6F4jsMM@lists.infradead.org
X-Gm-Message-State: APuU4Z9OP9i+zOdlLMgrlkEZNa9kPi2ryQ6rRcvMo/Z3tBNyL8dOUDiS
	/jBHvVt3B1aGFaZforttIrANy2QnME0L/iRqvqOMzd2YusRjIey0BaLl
X-Gm-Gg: AZFdTZd9xXbC6jxUe6Zthy2EDT7W0bYxW/LQclzppZmbEnGRtHUXW1a2Z8DOloV9e6h
	/JLL1ouB9d2qG6CRPGNeRtuXGG0GfgKx2+ZzVYmSE2GiJvQb8J8H+5yqo6wfv7xJNzW2ScwQx/x
	AFNGpObchyb0ICuOMnoSORNukgH5AULOIJfvt2H6/WnD+FIVb2UyEx1Xp3l9PfHXCZ8Gwt1yRRM
	nb2DfGDWqYysiZOISfqBOLLIRwnr3sBiqhma39GtsZoHQcwtCNiylkNDxxANH9w5laWnKP3t6ZM
	GbQ/wl+GWIlGRlZVDrnWc9ET0BE1HMUghGl4siwCQcvTKBBvZYCjnZ7fKb7w834URcAAt5lCJrO
	Ss/TNEIArLTcLDNw+qFGYTZ6IMk1xKKpXlmrwmABH++XqFj0qF/mbQHdtIHalaSbJNt0LWkrPDX
	cmqfg+xgy+cwZlAhWUAQKEiAoaV2twy3L1NkTAik3bDOeVD0frAKIl2UdW7C7OGHDBYyYYoB+u1
	+RUxldo7m31qYFgrH+8wCnRSNWQqNzVYoRJ4egFZRgekvptEhIRF1NaKRPjXP0rA4HeNGr7MjOb
	bEVNBH8ZnDCqI7S2L4dxbEAUFDBGAiEiZDTNmMCLx7hbwAHaT5GyHAJik4Zg0gqUcl7syGE6jQe
	387sJwM8etHsZ8CFfL9kDz3kz
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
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
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020435_894428_8753FB10 
X-CRM114-Status: GOOD (  12.19  )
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

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
