Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B66606A336
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 21:21:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=J/Bp0/IA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LGQAoQsu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zuQwHmifCLS1ZqMkvPsgVfGw48LrRO/Tr58LPY6Pyno=; b=J/Bp0/IALgS1XzSx0dvWIGbFfF
	uCdMo7qdTxXEyesgcevUEX1J1u2XsXulaW+12NVU3El3s84PYOsD+Noa98fcf1rrZ8vjIxAqsz1ca
	AWS8c3c+22bWXyAlqJzv/5X3vZXV8Q0C6rZKcrVri6IcL4U6OAZKCymbDcdQJ/oIYRL2cabJOaJS8
	lneBUrMt6SJaNS7FnZkmP+maIjBF/Hr04E0XYI++NqQUnbN2+++twShlQiEm+/DfprPSiOV02UhYo
	J8VL0d3ceohQQyoZhrtrxP60eWLeVkXffB1ICxZRHksL3lNB+0EkGxZlxPVMV40AvlBGR9gB099h0
	nA8AgPfA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2d1-0000000AOHX-3FIm;
	Tue, 08 Dec 2026 21:21:39 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2cv-0000000AOFf-0MSe;
	Tue, 08 Dec 2026 21:21:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD5F941593;
	Tue,  8 Dec 2026 21:21:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B3261F00936;
	Tue,  8 Dec 2026 21:21:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764892;
	bh=uX+4QhwiFLIIy6vwzEjPAvBw75Nt+RILTVLgZy6AS0I=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=LGQAoQsuJaFc/vpR/2MeMEjO1dOSxGl1ln3IpNXS1gnd3h+G23N8vorDTG80xb+YP
	 LBJy6DPLLqoxm730oEs6LMEprD52QDNEll4e2dN5292MKLfVv7uaEJ4OUGvmYmA0J6
	 TxQ59K/Yb+7sb9+QPcdVLBHvu1+OD00/Ny+fdbkRourVt8ZkQqe7jLpB9D8CjrziAo
	 0JpQldXVC0rhHLyH41GSnUF//z5tzeUR37t2wTpz4rSHWHn5FSw0a6Q+RkYS1uGdIi
	 NwauvMLReQhnx5XmZxB1nYh/8Dj+ac8u5GnRduGartf0WqiFVb7QMD7cwD9DkuTJcv
	 qa4sv+LYFFnJA==
Date: Tue, 8 Dec 2026 15:21:31 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Yue Wang <yue.wang@amlogic.com>,
	Hans Zhang <18255117159@163.com>, Rob Herring <robh@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Keith Busch <kbusch@kernel.org>, mx2pg@pm.me,
	Lukas Wunner <lukas@wunner.de>, Frank Li <Frank.Li@nxp.com>,
	Mahesh Vaidya <mahesh.vaidya@altera.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Jingoo Han <jingoohan1@gmail.com>,
	Myron Stowe <myron.stowe@redhat.com>, Jon Mason <jdmason@kudzu.us>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 3/3] PCI: meson: Remove redundant MPS configuration
Message-ID: <20261208212131.GA1595470@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261020122854.1500883-8-cassel@kernel.org>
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 20, 2026 at 02:28:57PM +0200, Niklas Cassel wrote:
> From: Hans Zhang <18255117159@163.com>
> 
> The Meson PCIe controller driver manually configures maximum payload
> size (MPS) through meson_set_max_payload, duplicating functionality now
> centralized in the PCI core.  Deprecating redundant code simplifies the
> driver and aligns it with the consolidated MPS management strategy,
> improving long-term maintainability.

*Sort of* duplicated.  It looks like meson_set_max_payload() has
always been broken because it always set the Root Port MPS to 256,
regardless of what downstream devices supported.

This series makes the core smarter and less broken than that, so we
should definitely remove meson_set_max_payload(), and removing it
should actually *fix* things, e.g., downstream devices that only
support 128B MPS.

We might even consider a Fixes tag, although this area is sensitive
enough that I would hesitate to backport to stable, at least for a
while:

Fixes: 9c0ef6d34fdb ("PCI: amlogic: Add the Amlogic Meson PCIe controller driver")

> With meson_set_max_payload() gone, meson_size_to_payload() is only used
> for MRRS.  Rename it to meson_size_to_mrrs(), update its comment and
> warning message, and drop the now-unused PCIE_CAP_MAX_PAYLOAD_SIZE and
> MAX_PAYLOAD_SIZE macros.
> 
> Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
> Signed-off-by: Hans Zhang <18255117159@163.com>
> Signed-off-by: Niklas Cassel <cassel@kernel.org>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 27 ++++----------------------
>  1 file changed, 4 insertions(+), 23 deletions(-)
> 
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 8559d132dcde..48e88e425474 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -21,7 +21,6 @@
>  
>  #define to_meson_pcie(x) dev_get_drvdata((x)->dev)
>  
> -#define PCIE_CAP_MAX_PAYLOAD_SIZE(x)	((x) << 5)
>  #define PCIE_CAP_MAX_READ_REQ_SIZE(x)	((x) << 12)
>  
>  /* PCIe specific config registers */
> @@ -37,7 +36,6 @@
>  #define PM_CURRENT_STATE(x)		(((x) >> 7) & 0x1)
>  
>  #define PORT_CLK_RATE			100000000UL
> -#define MAX_PAYLOAD_SIZE		256
>  #define MAX_READ_REQ_SIZE		256
>  #define PCIE_RESET_DELAY		500
>  #define PCIE_SHARED_RESET		1
> @@ -256,45 +254,29 @@ static void meson_pcie_ltssm_enable(struct meson_pcie *mp)
>  	meson_cfg_writel(mp, val, PCIE_CFG0);
>  }
>  
> -static int meson_size_to_payload(struct meson_pcie *mp, int size)
> +static int meson_size_to_mrrs(struct meson_pcie *mp, int size)
>  {
>  	struct device *dev = mp->pci.dev;
>  
>  	/*
> -	 * dwc supports 2^(val+7) payload size, which val is 0~5 default to 1.
> +	 * dwc supports 2^(val+7) MRRS, which val is 0~5 default to 1.
>  	 * So if input size is not 2^order alignment or less than 2^7 or bigger
>  	 * than 2^12, just set to default size 2^(1+7).
>  	 */
>  	if (!is_power_of_2(size) || size < 128 || size > 4096) {
> -		dev_warn(dev, "payload size %d, set to default 256\n", size);
> +		dev_warn(dev, "MRRS %d, set to default 256\n", size);
>  		return 1;
>  	}
>  
>  	return fls(size) - 8;
>  }
>  
> -static void meson_set_max_payload(struct meson_pcie *mp, int size)
> -{
> -	struct dw_pcie *pci = &mp->pci;
> -	u32 val;
> -	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
> -	int max_payload_size = meson_size_to_payload(mp, size);
> -
> -	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
> -	val &= ~PCI_EXP_DEVCTL_PAYLOAD;
> -	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
> -
> -	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
> -	val |= PCIE_CAP_MAX_PAYLOAD_SIZE(max_payload_size);
> -	dw_pcie_writel_dbi(pci, offset + PCI_EXP_DEVCTL, val);
> -}
> -
>  static void meson_set_max_rd_req_size(struct meson_pcie *mp, int size)
>  {
>  	struct dw_pcie *pci = &mp->pci;
>  	u32 val;
>  	u16 offset = dw_pcie_find_capability(pci, PCI_CAP_ID_EXP);
> -	int max_rd_req_size = meson_size_to_payload(mp, size);
> +	int max_rd_req_size = meson_size_to_mrrs(mp, size);
>  
>  	val = dw_pcie_readl_dbi(pci, offset + PCI_EXP_DEVCTL);
>  	val &= ~PCI_EXP_DEVCTL_READRQ;
> @@ -363,7 +345,6 @@ static int meson_pcie_host_init(struct dw_pcie_rp *pp)
>  
>  	pp->bridge->ops = &meson_pci_ops;
>  
> -	meson_set_max_payload(mp, MAX_PAYLOAD_SIZE);
>  	meson_set_max_rd_req_size(mp, MAX_READ_REQ_SIZE);
>  
>  	return 0;
> -- 
> 2.56.0
> 
> 
> _______________________________________________
> linux-amlogic mailing list
> linux-amlogic@lists.infradead.org
> http://lists.infradead.org/mailman/listinfo/linux-amlogic

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
