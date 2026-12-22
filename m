Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C891F606A333
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QsyckWEy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6oRTcKE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GvJZlsnv5UQJubYHS+UFtbtiX0mTzEp1fTRfUfZElxI=; b=QsyckWEyPrGe2Rh25TnBvpCIz/
	JCwj15Yzkfg2B3vK3Pdqc2XMiz2G+CBJ0XlF3XlE9/gqykdWB7P9yP3Vf+bXM52FzYDWD8AjCPbuR
	GA7DJPe92/W8kwCUigEEFkzQo+2sCalM8r50wY+nwdiIAC5YIo9afoNUDja+yYABvk4Cmti/iuV6k
	zUcohXEOiXIHzAUmfAf0XdTPPPT2f7q4qUIyzAxjFqyf5dRX3f7Ql10IAUvoz63DH0EsHq7jQQr4y
	2hihbmoqJqjrRXimnVKVqrE35FwrKoc4e8dS5BNBamqTIOzdyU0i1GKRl3YaRuQw3UrbBhQGI0kKl
	XWJFjaXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwxO-0000000ANMm-20WW;
	Tue, 22 Dec 2026 10:18:58 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwxN-0000000ANLi-0YjV;
	Tue, 22 Dec 2026 10:18:57 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 45EE362062;
	Tue, 22 Dec 2026 10:18:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 723BF1F000D9;
	Tue, 22 Dec 2026 10:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797934736;
	bh=p2/junZIirseepf94ELMiG9sTtI887+EhfPmBZu4ZEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=h6oRTcKEfRcnHjo6ALrekambQLMthXHNg+6ksmyPL/Y/J27gFY0TG16l5KJuJ8lVb
	 G9LBBII3cP5tQrNm428CxLEMW25EvCTYX+pRHxOqW6yE6PXovvx6fs3en4g3QE6Vm6
	 xPsS3PZC3AF5hR8pdGLDeF3qO3OpJ5dMrd/AZStYDMTDuBit7KUKM6ZSaqZk5RbZ9d
	 457gIJAPvq33QXAhEVzPsXIc9ML4oQqjn8SOOAfpZ4NBd3Zw0nJTVdszLXM7hNLYCv
	 5i4Wf1frxEuf2s4UtI29a58SpPoCvoOjQYVRNC4uP2AEMjfQOu+ptksxHl5Nj559Ed
	 af/c1rONCFOlw==
Date: Tue, 22 Dec 2026 11:18:53 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Lucas Tanure <tanure@linux.com>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Bjorn Helgaas <bhelgaas@google.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Stephen Boyd <sboyd@kernel.org>, 
	Brian Masney <bmasney+clk@redhat.com>, Yue Wang <yue.wang@amlogic.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jian Hu <jian.hu@amlogic.com>, Igor Velkov <iav@iav.lv>, linux-pci@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH 5/7] PCI: meson: add T7 support
Message-ID: <20261222-abstract-parakeet-of-charisma-fa9ff7@quoll>
References: <20261215230037.460215-1-tanure@linux.com>
 <20261215230037.460215-6-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261215230037.460215-6-tanure@linux.com>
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 11:00:35PM +0000, Lucas Tanure wrote:
> +	if (device_get_match_data(dev)) {
> +		ret = meson_pcie_t7_open_dma_window(dev);
> +		if (ret)
> +			goto err_phy;
> +	}
> +
>  	platform_set_drvdata(pdev, mp);
>  
>  	ret = dw_pcie_host_init(&pci->pp);
> @@ -467,6 +513,10 @@ static const struct of_device_id meson_pcie_of_match[] = {
>  	{
>  		.compatible = "amlogic,g12a-pcie",
>  	},
> +	{
> +		.compatible = "amlogic,t7-pcie",
> +		.data = (void *)true,

This scales poor and is not really readable. Use some simple enum for
variants recognition in match data.

Best regards,
Krzysztof


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
