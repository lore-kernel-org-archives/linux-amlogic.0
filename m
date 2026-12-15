Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EC92606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ggyLsZEV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=aLjC/GBoxsJhtxZY/e1yLZ/BPGaSDYHMBbb1KxEHee4=; b=ggyLsZEVfkynG+pIFWaI9KuKMk
	QRC0Way5I9LJjiPDO+OtDUyKZhqHRRiAELRWVbQBuRN0hdj9z0k2dxo26Ye5oHN02IIH40RAk4UCg
	wAeko0T1wOaQUMbHRVAQNNIwsna9zlCDJxnuBSgeJCbOHrrYwTezxIrNmD7qaO6BcvRdOWzK+SKNT
	pB2Tt7qgaBHr07mTjmhCX59TUx7vJSC2QaKTvsXDODUIGadezSGQbX4oHtI7xzp7G6lhZrLhqzA8A
	lVlk7mS9beSu4eGX9idfFzyvbWUxvAdhIy6PNUTEkSLRQZIalcotWf6VYxp7IWM/o1LhoMdwNljDn
	20WAP9NA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWT-0000000Bngd-3yY4;
	Tue, 15 Dec 2026 23:01:29 +0000
Received: from mail-wm1-f41.google.com ([209.85.128.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVr-0000000Bn6B-3R2v
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:53 +0000
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so9965025e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375650; x=1797980450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
        b=A0vuvkTzJCYU1yTuGqN8pI7kVNBCCVJTo2wXP01wHNR40aK1RJraf+B8MEQ3kgTdyf
         SGee02OZ890Fje4XUnEndQbwziBSUMRZFxR+IUz2ax6sVPYbMEkhPbF+nYj1b8OUoUkO
         v8vgEnm2q5x4vpeHKq0w6wPEoextCE73XYFHtH99MzAzV23wZavQxJzAzWBVuIhHDSHR
         GWXNUOuJpHxnFlNogFBltS0v7f5ZHe77y4j6OsBdXycSNrJvPWXrBcE15R1XVtalkfPm
         IHQIbkgFrUeA+U2LKce3OgdqoWOvfVxirlcOZBjLVr892AlMNajamG33Ndk/0nJLv8mj
         5tPw==
X-Forwarded-Encrypted: i=1; AL+hErEs6jrUO1EW8DaXBWyDDwentVwNtDeyJXO4j2Qxq2rLIZvstah0zFcP3E6B1DENG5hhF802jthG4IIAY5D0@lists.infradead.org
X-Gm-Message-State: AB4q+uGssTOenXcrngYtdLzHnKzie1ZHwWewnflBSaueaa1JwcMsxS8a
	8hOsMAaz1zaF3PGw7uy9dNdQqUTHNU6RLFoRnCJ0jybJ6tPAUSYnk9tYpoH9FeA/
X-Gm-Gg: AZFdTZf/g0EvbnPMu4648N8gEsC+t7g/g/ii5Sn0e7bMvi95ctUKFr/raMu9YML5HBD
	uloADt3jkHsBQXT4UOI3qisOhCeU4IQ3i6Z1Zc46+OS4DEPRdEGWPgy24Z42y8DMi3zphy/1xlT
	BHeXa1XuAF3KLNLtV0pIT2VWdV0lluCMJo75Jtar8ZUC/RTYglfebVkhbXTfhAV0D6J8p23E2bW
	s1mqhgeUDdI6Z+RKDgLY+OJVNLPzYMAuBJ42PBEmn6ASlIRBPRbezNGJ0UXUv/xsZOiuwPpzDKa
	aXEwPZjJeSfV00INYLqj3uk4fqGHliE3MQCtX8Jat0DeKvPksXA525l9Ih/S/QshFOj5iFKnPRb
	/7IjOk9bFQRNX/JA5OiVWaPdDHpiY/Q0iMB3Rwuo/HxYaZ8zM+9VOMBCa9gB1eoe15A+hiAEw3k
	np71y3/ajFOJUv5qUBCqvryIKihH3DTavHB+nUXRO5u6AMz/I/L2UKPmDomFCDtMxqRkP4uBtkl
	vj6+J+dm55fQmXDHdRaNPsvZpjRJlCh86suS3mycUES/Tnl8HUtCU8XO65ihXA7Iremb1O9wxIo
	bwsenDlQ4ytMfAKbE5Q3YdaysNJMZX0XJr7hZZsowqJw+R3rs4fHTnPPk2bHw7jC9oNtna4f1CU
	/F8E79iBgbNG/2FUu4dWCvV17
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr12003985e9.19.1797375650037;
        Tue, 15 Dec 2026 15:00:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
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
Subject: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot
Date: Tue, 15 Dec 2026 23:00:37 +0000
Message-ID: <20261215230037.460215-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150052_707908_BE33CAF6 
X-CRM114-Status: UNSURE (   8.77  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The M.2 M-key slot of the VIM4 is wired to PCIe A, with PERST# on
GPIOH_3. Enable it with a 64 MiB DMA pool below 4 GiB, the range that
the firmware call can open.

Tested with a Samsung SM951 NVMe SSD on the Khadas M2X board.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..99f442599737 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,13 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		pcie_dma_pool: pcie-dma-pool {
+			compatible = "restricted-dma-pool";
+			size = <0x0 0x4000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -354,6 +361,16 @@ map {
 	};
 };
 
+&pcie_a {
+	memory-region = <&pcie_dma_pool>;
+	reset-gpios = <&gpio GPIOH_3 GPIO_ACTIVE_LOW>;
+	status = "okay";
+};
+
+&pcie_a_phy {
+	status = "okay";
+};
+
 &pwm_ab {
 	status = "okay";
 	pinctrl-0 = <&pwm_a_pins>;
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
