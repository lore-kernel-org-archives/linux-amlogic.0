Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B68606A31D
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0yVqeNjJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kcetQ9B4nJbFBdZUDvk+VjPCUc733iVgPA/aweSVju4=; b=0yVqeNjJYcQshLPx398vsfosnB
	bfiL64R3fjCP5MpGtcyAlzHL2Oeta+nVrEZpW+E4V8l7lIZbK0twte8PnIQiXRMuRswQKquMF8s1Z
	ARNt8fYTzTNl2ciHreT2E6Q+UMlkPbNPBqiah+L8EBvNAAZTgSd1q8Gli9NYxWe4lqyxliuXtD8zD
	sws0soXxNi9n0khQDCZSuvIOJ5HyXYeaCjmEuRQSulOcaXg03yDgFy1g72ArYuvZf+VS4N6YTwcXK
	X3FfLBs7RNSYDb8m1WXRcBTNDE16ZfD2kGBaDHKUTJPYWOaXR+ZsqzCgtsLmBshMXmydrmlnxbxzz
	2Yr4GwOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiH-00000004hPw-12Fu;
	Sun, 13 Dec 2026 11:25:57 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhg-00000004gbb-3abT
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:23 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1635101f8f.0
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 03:25:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161119; x=1797765919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
        b=xWawNO1MdlMdCgQFrEzmOflvluEYPpQnQPASdsR2f9eaxahx7hFCefytqCV+scniAM
         ZGUuouY6+vYoISbKufUR4bepAmjarh0NVNIpEgSKi118FWTmSf3OZvITBC2cUSSWaP6B
         L3vLX7YLmVEY3hdwMSyKQwFhdx1om8HrIUl2dPp2+K5aBIIkoFtwJTMNn9wNGUi6UfRS
         rLkfJJ+Q/RrI0vGP1yB4HqlYI1+NS+VaLG75ZeTFvdTYzJCvdIIM/rwF60cwv2ZlS/Wm
         lJEYfMEImMaeUfSSbxUw1VfMDw/IrnJQigxnbOCv4nxc09gDXHjUri8uR50OBIHlfsQB
         FzOA==
X-Forwarded-Encrypted: i=1; AL+hErFX6oQffLnRtcoyZUcyrojPvPYsEue4PoJKH+KPUzwMyV+qB86F8AE8epTSx4cEbaDZ/t5tqTY4CIJvPBGH@lists.infradead.org
X-Gm-Message-State: AB4q+uEy8CHcMl6l+X5eErQulXnxdddzQrfK6nsPtjx9iuVcpPtzd0/C
	s0Y9teGK/GQzPJlO1fhRHx6oj6gemkyOWK7OAL2Yl5B698TXsa+7ARlu
X-Gm-Gg: AZFdTZe1pGsC0ftvFd6twm/XWuilYn5CxaetBnQ5MlQuhpIs5cxiX0v/Av+hZYcaixB
	HXbLmbIeDcE39vyBtegWLJGBOIhm3yEsafD/xhWDEqyZYHaUMNBs5olOQnuvgQM/7YrAC4s59ds
	ttDHrQuoTKjZ72LpW5M01YiJT2fS+SJ1v0EAERxzW4vbjs3Z2Xqk21/FMZYfUNcrjX9c+eVy25S
	c7987rDKSqcRFmBZuGI3ln7wps7CHysQzStHLYRamb5StuktWQOdjL9t7yg8aY0h6FIuxDKb88t
	FebftSzNla7cMKG353gSHYMg/ggD35cDMNtOX5hlG2HaM1AEDuDfh0NDL4nYpeKYJbtn8vxHF9P
	gbUK2PQQshbBoB+LMZLGS5EUef3E3+iNrE1HtsWHalNlxK5OIKBvVHLfNZA/FNQjIUor1IAhwUQ
	wJSs9rW/Y4gxSEfgC04wdTwQKFmYAv7uuGwPc8zYHe1kj9meWOsQABSgTPs752bP29x+fBmjEua
	CLxPlhKhtwy/UqChhrVMjtUNGLloicK2IZCYLTQUlrRzyuwxof9kRgmiKymIi9RCPVMIWX1Toec
	hBxl74aksLge7+mQEK2da0qCqi5yhvIfxa5EIZM8MiLADPgzb2x3HP3kWtHfc/dWWAFMqu+oB32
	amfOCE45AIw8e7JZNN/PsWuPt
X-Received: by 2002:a05:6000:2506:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e4e54927a9mr7485079f8f.17.1797161118869;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe PLL
Date: Sun, 13 Dec 2026 11:25:08 +0000
Message-ID: <20261213112510.961141-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032520_999823_F4E227B6 
X-CRM114-Status: GOOD (  13.10  )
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

The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
so every request to set its rate, or the rate of a clock below it,
fails. A device tree that asks for the 100MHz PCIe reference clock
with assigned-clock-rates gets an error in the boot log when the
bootloader left the PLL at another rate. When the PLL is off at boot,
the request is ignored without a message.

The PLL runs at a single setting, written when it is enabled.
Describe that setting, as the G12A PCIe PLL does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..029bde5d13ee 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -312,6 +312,12 @@ static const struct reg_sequence t7_pcie_pll_init_regs[] = {
 	{ .reg = PCIEPLL_CTRL2,	.def = 0x00001000 }
 };
 
+/* Keep a single entry table for recalc/round_rate() ops */
+static const struct pll_params_table t7_pcie_pll_table[] = {
+	PLL_PARAMS(200, 1),
+	{0, 0},
+};
+
 static struct clk_regmap t7_pcie_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -339,6 +345,7 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.table = t7_pcie_pll_table,
 		.init_regs = t7_pcie_pll_init_regs,
 		.init_count = ARRAY_SIZE(t7_pcie_pll_init_regs),
 	},
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
