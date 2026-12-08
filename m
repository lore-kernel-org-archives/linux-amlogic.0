Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37F4E606A33A
	for <linux-amlogic@archiver.kernel.org>; Tue,  8 Dec 2026 21:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=crR+o25n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WYkMZyMk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FrZG98AIo3vB8lZzCTcnXnuU+F1cCtsndGh2pIV7v2Y=; b=crR+o25n9EdDX9ChJmt8DZ+fRc
	e7NYiZs7ly09nFXjX1Ap+mJICtcpPllehYPSniVHK2m0uimlq/vGU2qfCe03V95oAWr7uZF8S81o/
	z4Hv7p1RT57PIzrSU//9eSwBeqArWP3stpFrqOLv9vLRThC9xHXjt4Qp2Yk8f+z4rr4IFEknwC0iR
	vLZQ1n2DkLLF+bra912HCrUQvKllvChzAOoTp3vXKm83JITc0mhxujXGZCiFk601AM2yZSAB7Phsf
	HeDGQqbR0dOFQ6OlIQPA7uymo3dHbyy9aHoiGcJIlHzPkYIDCT5RMJ3nka/uDQaVxMjqbh+t8xU6k
	ljcmEUsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2eN-0000000AOxB-1f6U;
	Tue, 08 Dec 2026 21:23:03 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2eG-0000000AOu7-2L7A;
	Tue, 08 Dec 2026 21:23:01 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E3B141FB8;
	Tue,  8 Dec 2026 21:22:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02E101F00A04;
	Tue,  8 Dec 2026 21:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764976;
	bh=kexmdLajC7dNQzWyVPyWvmbX5uIYrvf7nBmsZe5Of30=;
	h=Date:From:To:Cc:Subject:In-Reply-To;
	b=WYkMZyMkTUL3r8zUw96FHbey/DzX62hjhGokz9GyVjBp79n7Uhssmrhf50eni1jg4
	 GBO/xLEEmG4eV5rhBL0gfSdLDl6hn1PXnzF9h9k80ZoIr/TIVxz0iCgMfM72z/f0ru
	 Ef4BQiJTJXwwChTfabO5cpnwAonSuHUPc5lWlTRvoNjJHxZyh2bDMsAjcJ3TN2Ru5O
	 eHEK/acl7KHJsN38qmPRjtl3KeweYqDcW7SlZTVjBJ696EenirMWFXhd8CuvptDYn3
	 ZtQ4xLOsdKdEhDyQaQ4h4AxLvh8X+IntgOZPixwDJxptZ3NEAdat6PxnqZDZ4YxASp
	 Jj4eqaHhWE3fQ==
Date: Tue, 8 Dec 2026 15:22:55 -0600
From: Bjorn Helgaas <helgaas@kernel.org>
To: Niklas Cassel <cassel@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Yue Wang <yue.wang@amlogic.com>,
	Hans Zhang <18255117159@163.com>, Keith Busch <kbusch@kernel.org>,
	mx2pg@pm.me, Lukas Wunner <lukas@wunner.de>,
	Frank Li <Frank.Li@nxp.com>,
	Mahesh Vaidya <mahesh.vaidya@altera.com>,
	Ricardo Pardini <ricardo@pardini.net>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Rob Herring <robh@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Myron Stowe <myron.stowe@redhat.com>, Jon Mason <jdmason@kudzu.us>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH v2 2/3] PCI: Configure Root Port MPS after scanning its
 hierarchy
Message-ID: <20261208212255.GA1593242@bhelgaas>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261020122854.1500883-7-cassel@kernel.org>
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
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Oct 20, 2026 at 02:28:56PM +0200, Niklas Cassel wrote:
> With the default MPS strategy (PCIE_BUS_DEFAULT), pci_configure_mps()
> only matches each device's Maximum Payload Size (MPS) to its upstream
> bridge.  Root Ports have no upstream bridge, so their MPS stays at
> whatever firmware or the hardware default (128 bytes) left there, and the
> hierarchy below them inherits that value even if the Root Port and all
> devices below it support more.
> 
> Once the hierarchy below a Root Port has been scanned, and before drivers
> are bound, set the Root Port and every device below it to the largest MPS
> they all support, even if that is more than firmware programmed.  Do this
> from pcie_bus_configure_settings(), which the host bridge, ACPI and
> hotplug paths call after scanning, and from pci_rescan_bus() and
> pci_rescan_bus_bridge_resize(), which don't.

I can't parse that last sentence.  Which don't what?  Maybe this needs
to be split into two sentences, one for
pcie_bus_configure_default_mps() and another for
pcie_rescan_configure_default_mps()?

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
