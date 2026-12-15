Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33FC7606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cLYkNGLs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cE8HYSa8kTpfxE8T6/1qGStr0fFZjpG0D4Tzmp9vAEA=; b=cLYkNGLs/H0064tJ/jeIl78RL0
	ShiM6TznZb+3aZsb1H5sQ/0afmzdsphPVX5iWGgP7HS3AxGNhQZuIy0BIRekZCp6WjtReweIGN0YW
	16lgmVpiQMXe9gw8t4DE/1O3JrVjysNW/Lnh+O6cdwkH3UN1XZ1qn5vrqD5HB8cYvnRaE5h/PMN/c
	x6zktbT6N+IE723owgE97cUpQNAH7UIDkEnWaHROD5wFb7Z5DMCG8oOlVPiYsOU/nty3ZYQwhTlwS
	SwRLMRsLoAgxR+7X/TDCqqq/TKpWBp7paqCaV+8J7hfD8XOA0tqoDfYWEGP7yetX+ir5PNAgjkozd
	sE8d4EDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWE-0000000BnUv-3hwU;
	Tue, 15 Dec 2026 23:01:14 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVp-0000000Bn2v-0AJi
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:50 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso8326625e9.2
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 15:00:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375647; x=1797980447;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=47qeDH69pSG1MWw2GdhMIwzMPgE3ResUhRjW/a9ZJxc=;
        b=Me9Kh1KbVC5efve+fDy8rfBCehZV8t6rDXDXNB7aTON9/4/tzs1CzurcP6beBTHXVX
         w5IHBLgEffRdWwhMcVf03364HqldUm+t3PLXFPmVYe02QMxkCQaMdDxP365q5IudoxUE
         RSXqac++gACUBO1HNUU2sKLpz0ZrVR8LLwA9rhzt9cqFnhAz8WCRLSCEBPevfupxZ4hs
         r0LohyafQJmRDmxmTCa5VaLNNO9KzwdVCxFnhpRDfnok4tDBD9I0q4ykuzJmctvAP66B
         CeYrOONcOv0lMMrq8jjQHw3oMtl5ZESeA35JgpftEDDRjijC3WFCHusybotmZmHmZ06F
         B1fQ==
X-Forwarded-Encrypted: i=1; AL+hErFqvtegpdNQYyIZdXc8Zclhix2S4shLDUIKisCK1X/pGETCJoXA3zizpYP6AdygyAo+buYqsRd5XSwWmFC6@lists.infradead.org
X-Gm-Message-State: AB4q+uHwosCq1qgTuwATsDP0Crd2BxivXZS3GTUejIGsJnJvPBBQbkyZ
	2K9rt3GsROHnvoCqUE8nWjaX7SypblaWu48M1wZL2eLmYFmYiWUHb3mr
X-Gm-Gg: AZFdTZdH09jgFFRkwGiSBuB0zzESNOB/4iwKc2dWah4QFxzlQfms4Ue1jeTF8FF6AI+
	xMPEoK9JIlC7BETiTnxRzItbpQMTEl3ReXXcM0OCTgu84KQxMk9NGWaYOsBwZxCdJNOvSusMmEi
	ntyGG9tHjH2vF8NpgWI+rFkisfsA5LtyiZVC6g1qN2gQa2sBK/BEpulLjIBNc7eqNyDO7WrCx89
	A7E2JCHrGjCrayhg68quIFKv5dofG9BtY9noKOitrSyHJFtEMjhaStupPBvxERODzkJdOrd5Dwz
	WfCYCSY0f59wcY3H2Woq51687YnNuy+6jiTssMD+e44nDP0I9kRm/1caiPHAI9xKwZcjafCR7h8
	5gNmh9pzEMGNk1FccViiyjmk8Fos70n/e4GpS/TRjLpo7NJKnwGkvpUbMO4B1LApvEhNy4tdla/
	sgQNEql2575z90YbeobeouE5ApDR3zQ55H+MUcvbD/R3j3pp5AZOVUh2iVlldnFFh3F2RP+h9L7
	ecx2D7MgwWR9TMqw1/QbERTBg/cxhTguUMQocKYbEmHQvMIGQZ2ka1gAFM8vJ2IsjSUMHTWTI2m
	YT5djCTLM3xWpDtYXcqGbEFjzmK2cdl30gC8CW9AvWtW2J8yB2or2x/2AgrR6QOiiKiAOSmAKK4
	iOUkCCGRxrA5uZw16y40ZZFlCK7Jv7P0sqzkBiQZbK02qgg==
X-Received: by 2002:a05:600c:8284:b0:4bd:7f96:5f0d with SMTP id 5b1f17b1804b1-4bd92d3c0e5mr13894195e9.24.1797375647263;
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:46 -0800 (PST)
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
Subject: [PATCH 5/7] PCI: meson: add T7 support
Date: Tue, 15 Dec 2026 23:00:35 +0000
Message-ID: <20261215230037.460215-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150049_213827_4BD54DF7 
X-CRM114-Status: GOOD (  17.01  )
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

On T7 the memory controller drops all DMA from PCIe devices by default.
An NVMe drive enumerates, but its first command times out because the
data it writes to memory never arrives.

The secure firmware can open a window for PCIe DMA over one region
below 4 GiB. Open it over the restricted DMA pool from the device tree
at probe, and close it again on remove.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pci/controller/dwc/pci-meson.c | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)

diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
index edf967078389..eb0fbc9f66ac 100644
--- a/drivers/pci/controller/dwc/pci-meson.c
+++ b/drivers/pci/controller/dwc/pci-meson.c
@@ -6,11 +6,14 @@
  * Author: Yue Wang <yue.wang@amlogic.com>
  */
 
+#include <linux/arm-smccc.h>
 #include <linux/clk.h>
 #include <linux/delay.h>
 #include <linux/gpio/consumer.h>
+#include <linux/of_reserved_mem.h>
 #include <linux/pci.h>
 #include <linux/platform_device.h>
+#include <linux/property.h>
 #include <linux/reset.h>
 #include <linux/resource.h>
 #include <linux/types.h>
@@ -36,6 +39,10 @@
 #define PCIE_CFG_STATUS17		0x44
 #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
 
+#define MESON_T7_SMC_PROTECT_MEM_BY_TYPE	0xb200e023
+#define MESON_T7_SMC_UNPROTECT_MEM		0xb200e024
+#define MESON_T7_MEM_TYPE_PCIE			0xc
+
 #define PORT_CLK_RATE			100000000UL
 #define MAX_PAYLOAD_SIZE		256
 #define MAX_READ_REQ_SIZE		256
@@ -378,6 +385,39 @@ static const struct dw_pcie_ops dw_pcie_ops = {
 	.start_link = meson_pcie_start_link,
 };
 
+static void meson_pcie_t7_close_dma_window(void *data)
+{
+	struct arm_smccc_res smc;
+
+	arm_smccc_smc(MESON_T7_SMC_UNPROTECT_MEM, (unsigned long)data,
+		      0, 0, 0, 0, 0, 0, &smc);
+}
+
+static int meson_pcie_t7_open_dma_window(struct device *dev)
+{
+	struct arm_smccc_res smc;
+	struct resource res;
+	int ret;
+
+	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
+	if (ret)
+		return dev_err_probe(dev, ret, "no DMA memory-region\n");
+
+	if (upper_32_bits(res.end))
+		return dev_err_probe(dev, -EINVAL,
+				     "DMA window %pR above 4 GiB\n", &res);
+
+	arm_smccc_smc(MESON_T7_SMC_PROTECT_MEM_BY_TYPE, MESON_T7_MEM_TYPE_PCIE,
+		      res.start, resource_size(&res), 0, 0, 0, 0, &smc);
+	if (smc.a0)
+		return dev_err_probe(dev, -EIO,
+				     "firmware refused DMA window %pR: 0x%lx\n",
+				     &res, smc.a0);
+
+	return devm_add_action_or_reset(dev, meson_pcie_t7_close_dma_window,
+					(void *)smc.a1);
+}
+
 static int meson_pcie_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -437,6 +477,12 @@ static int meson_pcie_probe(struct platform_device *pdev)
 		goto err_phy;
 	}
 
+	if (device_get_match_data(dev)) {
+		ret = meson_pcie_t7_open_dma_window(dev);
+		if (ret)
+			goto err_phy;
+	}
+
 	platform_set_drvdata(pdev, mp);
 
 	ret = dw_pcie_host_init(&pci->pp);
@@ -467,6 +513,10 @@ static const struct of_device_id meson_pcie_of_match[] = {
 	{
 		.compatible = "amlogic,g12a-pcie",
 	},
+	{
+		.compatible = "amlogic,t7-pcie",
+		.data = (void *)true,
+	},
 	{},
 };
 MODULE_DEVICE_TABLE(of, meson_pcie_of_match);
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
