Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0799606A339
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AMeyI51c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5zmIAWf3j/PdVHPoUMD0ef05hnfwUbJ5TgItmLu8uQo=; b=AMeyI51cyDdpxsL/CG6iHoH9oQ
	/Ygig4yNyw+U84ymWbu9fpp1SLgcXaCTjJ0gsnmJqv+lopCzoItdANwLI9Fp9dLZsq54jSVhK/SFB
	SvYp+uJr6Ya42w1HaC8OGRRL7w9Hq4UQAx4Q/GZGBpPRkjNB30hInyZdPcqzIgDxaZj8Q/txB3fp4
	kWFBO0xroG/Po3usS2MEkSy+75kuRyB8icKlFNPwJ6tjREh3gnjCezZdF9oUKm3J728Cd3et0qkSj
	w6YXyk5dAlBv11tk7rofsHHuln3pJffi1Zyn4f3gBh78TfpGTA77wGCf5XDISCNARlgEY4zQ+/Inw
	T0jNK+lA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVn-0000000Bn1D-0gdu;
	Tue, 15 Dec 2026 23:00:47 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVl-0000000Bmy6-0tOm
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:46 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so8088475e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 15:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375643; x=1797980443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
        b=A/zHMLBJvVZyKRq7e1WdPs8kr/I6xLvArJbR2UROMJG2Qvrt4UaXd0A98PdDRe1pbC
         XK+gfvK+QxcX0rYxV01G5IyJkKFZU/6ykxwAFaUP/zUlZKRlDT406srbRp/iazTGsU/9
         vI+977ynq5+/ENP2EiRXVXBd0w33Be7by0Y4keWIocgyM3b4MkPDOnaUvtJYrKdKADfm
         3vvUuM9IQzyV4TvhQOR4xRTfSbI8YjrjV8p2yJ9lrFwWZL8aYK8sQRSk15TfMwfPJd0B
         f1T7ZtKEbSltRhGXGCo/UDXunShpW9y/Dyg8Em63HQh4YVRQklnL4ypqrdzBafb2RpTo
         ePRQ==
X-Forwarded-Encrypted: i=1; AL+hErFo3mZ5Wb/UxbU/hMs+Ze1F3zx+n0zIHf05uD4Roqhu60KdEvcSi4tcS8DwJFdUZwQEfQHGDCbMX4ufVbkR@lists.infradead.org
X-Gm-Message-State: AB4q+uHhqfqX820uD7kuOb5MH2+Ux6xzYUDwsHU4dKVRc6XXZqT0zfT4
	fToF5a0NlSKsmPoyChzAKAZLdN7hr17Z9K/v6TPNtOE7BxVmDIpoq3ZN
X-Gm-Gg: AZFdTZfR4/h9u+HU+Js5YY50d1RK4J0e9crBNBRkM29VSOpNCKfL6N84m6k/G3wX3nm
	A49+ix9mn7hVJslxQWB1C9igQURpguFcrWbiA/wpCM+HOUpvCE4LNvOsNLcOK1dsGbLIIiFfxYP
	xKJZHwkDjMmk+HcZ3dZW63Sp6BQtGF1SbbGUgdQ/zyEZOphaf39JFFkGXKR9bGarZ7I4yaxLRRr
	aADliFEVLuUB5QVuROauIu1mPPuWGwVia5MXxYENcpwVoBXScLymaCb7isXv1v0L2rFGowBHikn
	5pv5TlFYXKzg/KRe3Qvgyknb2uRhg0AXU0oxE6SiW0S2wl63hslYjBPr1tLZPdFDeuAePU83BX1
	sK8UM61JwGpj4o/C/LLUCaJu6LNZ+R3AwU2r8utLUR891Ebl1iIs70LTPGk/z15aEIphAo03I8Q
	c5Uezfqa8YfX0FltKhDZjSi0q2jQi+mjjxEHQfNDLgbis3zXp5CU7xHbRzCB4i3eW19mu9IT/0y
	U4RenpO8a1rW70q53iOjHiymm3UmWmhzBBf+Vldjk5D6E9Qwjsqb8yA0UENlfVuY4uzazDaMH+p
	PLIRVmZen2UV7qevHcrO356X664JhO8KQlxRmMRMCIDmgx5fwRbWA801zcqPzYpPevy9C/NF0+H
	8lc6SUhMXUTc1qmZ9uiG6v66b
X-Received: by 2002:a05:600c:c4a7:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd936d1796mr8378385e9.28.1797375643299;
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:42 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 1/7] clk: meson: t7: keep the memory controller APB clock running
Date: Tue, 15 Dec 2026 23:00:31 +0000
Message-ID: <20261215230037.460215-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150045_273195_DE27DD06 
X-CRM114-Status: GOOD (  11.83  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The secure firmware accesses the memory controller registers through
this clock, for example when it opens a DMA window for PCIe.

No Linux driver claims the clock, so it is switched off at the end of
boot. The next firmware call that touches the memory controller then
hangs the whole board.

Make the gate read-only, as the S7 driver already does.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..eccda4e188f8 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -934,6 +934,9 @@ static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 #define T7_SYS_PCLK(_name, _reg, _bit, _flags) \
 	MESON_PCLK(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, _flags)
 
+#define T7_SYS_PCLK_RO(_name, _reg, _bit) \
+	MESON_PCLK_RO(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, 0)
+
 static T7_SYS_PCLK(sys_ddr,		SYS_CLK_EN0_REG0, 0,	0);
 static T7_SYS_PCLK(sys_dos,		SYS_CLK_EN0_REG0, 1,	0);
 static T7_SYS_PCLK(sys_mipi_dsi_a,	SYS_CLK_EN0_REG0, 2,	0);
@@ -995,7 +998,7 @@ static T7_SYS_PCLK(sys_i2c_m_f,		SYS_CLK_EN0_REG2, 3,	0);
 static T7_SYS_PCLK(sys_hdmitx_apb,	SYS_CLK_EN0_REG2, 4,	0);
 static T7_SYS_PCLK(sys_i2c_s_a,		SYS_CLK_EN0_REG2, 5,	0);
 static T7_SYS_PCLK(sys_hdmirx_pclk,	SYS_CLK_EN0_REG2, 8,	0);
-static T7_SYS_PCLK(sys_mmc_apb,		SYS_CLK_EN0_REG2, 11,	0);
+static T7_SYS_PCLK_RO(sys_mmc_apb,	SYS_CLK_EN0_REG2, 11);
 static T7_SYS_PCLK(sys_mipi_isp_pclk,	SYS_CLK_EN0_REG2, 17,	0);
 static T7_SYS_PCLK(sys_rsa,		SYS_CLK_EN0_REG2, 18,	0);
 static T7_SYS_PCLK(sys_pclk_sys_apb,	SYS_CLK_EN0_REG2, 19,	0);
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
