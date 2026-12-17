Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E75606A322
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 00:15:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vl/v5tc0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GaeSlumM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=VnzuVmHsOzWUL6NvGF36MXyQ0QvG8Fni84Lm9rdHBfs=; b=Vl/v5tc0hYWtT+8CjcQRXkql8G
	bku81IRZlg46SvW6tdfeQnDwL+u5vWCuuQc2ShPEPdF3Bz8wyqof5QL04TZJnUu6lP3zZQ5sAYCzl
	4CYImEkmGbr7pnlFcj7bj7CjJnNL0c8fGGzlxCmXn1biJaGYnuOKWEbSuOcfyF+WDtr6wwJCb1nTU
	Xh+u5Sb8ccsaQtDMlzhn5Sh/xNIPBSKiKylBjLDkFXOZspcU4WfCRGEYj9ZQwpv4E9PvQEqKwgnie
	/AK+uJ8GIpG/NQwE0++oTGvEl4cN6O40dBuqsshoizAdow/Izvt0oXOHfLLMCQ+WiwtwmerDesKEH
	F78/7AEQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdzA3-0000000FN2J-14sG;
	Thu, 17 Dec 2026 00:15:55 +0000
Received: from mail-qt1-x845.google.com ([2607:f8b0:4864:20::845])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdz9z-0000000FN0R-3HNM
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 00:15:54 +0000
Received: by mail-qt1-x845.google.com with SMTP id d75a77b69052e-55dbf67a45dso2904421cf.2
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 16:15:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797466549; x=1798071349; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=GaeSlumMGCgBj0KY14LN4AhiTOehdTEzJ+wCx5y7WYLHkdj8iuQomWcuwbyIPTf0Uj
         dM/rczybIvDpfrhg0iYRJOp2TTRJpNsj8NG+lwEwtZpiNNDApEDZR2wXknnplW7Bqdvs
         FjDyhPDbv2toKWPQbneFEuHuvGj4W9vitW7RKUwJoYXvL4a9m7v4I1Aa1Rj5TngSPT9Z
         wL19b6pHrMkcapvADNWEKIlarGfNyXaj/d6S1nGCcZftOTSfumBIRO0dX3YiOoXuXnJ3
         81KA+LfeZWVNMr5tnDmLDUeXQOQimfG0JaqIv5b779TAeWl4En2PHb4yflnEM4lgJfoV
         VFbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797466549; x=1798071349;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wI4srzAJV/fyaxUYwCceGSup65oYB5n1Osq7IrlQSRU=;
        b=RC0kI5UDhmgQgjDdVxmqCqGT0VGfcDyBSKs5tL05EhK6bK6sOp5H5vmho7ljjBZTRO
         aNgAyQtQLX2nMii0osSGqfoF4e9if1AqD8N/PyLfH8c6J+boTbI6f8yUWVFz2UNK0JMv
         URxvb463rEhKi8DAbj+kdfXDyG/6RdZWDPIPq5UU5QfOOQn6B+GHmx86aAeUKebgfN7u
         QdT6RgMuR+qcKLTpuSUymuszsiOROhcZEa5XYdOmCHxhqinewwt1ZoEz7xrlkStRxxky
         opokGSsONuuvAvhKhaTsDAzZtYZnv6pGqKCLZwwFvDL/HehfPjUZsgAmFZO09Pt/FugM
         YYZw==
X-Forwarded-Encrypted: i=1; AL+hErHNSncGcpr/gsi82bBJz2Z0IW+qCFlXaKPEB9h2tnZHrV6Rca//ESkGr2ANg0M/ZaC/sV53Wq4NGUHRb0u1@lists.infradead.org
X-Gm-Message-State: AB4q+uGSMWhD4Se1IqKQooTv15nfamxdusFJKBIiYkBghBWAZkHn1LfV
	XG5Iey4MtGoDlnC+9rsXHrvf1iG1VLflnihkT5T3waFONzGefFthO9t687n4xicyZEXNiUgDAT5
	OWx5m2WWe2Q==
X-Received: from qvrr15.prod.google.com ([2002:a05:6214:c8f:b0:91e:a5c6:343])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:622b:309:b0:55e:323d:7828
 with SMTP id d75a77b69052e-5603ff9d1f5mr52629871cf.65.1797466548010; Wed, 16
 Dec 2026 16:15:48 -0800 (PST)
Date: Wed, 16 Dec 2026 19:15:47 -0500
In-Reply-To: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261208-ethernet-nvmem-cells-v1-1-8945cd8bf343@telaak.dev>
Message-ID: <willemb.17d233ba165a1@google.com>
Subject: Re: [PATCH net-next] dt-bindings: net: Move nvmem-cells into the
 bindings that use them
From: Willem de Bruijn <willemb@google.com>
To: Joseph Telaak via B4 Relay <devnull+joseph.telaak.dev@kernel.org>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, "=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?=" <rafal@milecki.pl>, 
	Vladimir Oltean <olteanv@gmail.com>, Claudiu Manoil <claudiu.manoil@nxp.com>, Wei Fang <wei.fang@nxp.com>, 
	Clark Wang <xiaoning.wang@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>, Heiko Stuebner <heiko@sntech.de>, 
	Yixun Lan <dlan@kernel.org>, Maxime Coquelin <mcoquelin.stm32@gmail.com>, 
	Alexandre Torgue <alexandre.torgue@foss.st.com>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, Inochi Amaoto <inochiama@gmail.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, Frank Li <frank.li@nxp.com>, 
	Shenwei Wang <shenwei.wang@nxp.com>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Maxime Ripard <mripard@kernel.org>, Florian Fainelli <f.fainelli@gmail.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, Claudiu Beznea <claudiu.beznea@microchip.com>, 
	Paul Cercueil <paul@crapouillou.net>, Gerhard Engleder <gerhard@engleder-embedded.com>, 
	Po-Yu Chuang <ratbert@faraday-tech.com>, Shawn Guo <shawnguo@kernel.org>, 
	NXP Linux Team <linux-imx@nxp.com>, Marcin Wojtas <marcin.s.wojtas@gmail.com>, 
	Lorenzo Bianconi <lorenzo@kernel.org>, Felix Fietkau <nbd@nbd.name>, 
	Oleksij Rempel <o.rempel@pengutronix.de>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, David Wu <david.wu@rock-chips.com>, 
	Vivian Wang <wangruikang@iscas.ac.cn>, 
	Christophe Roullier <christophe.roullier@foss.st.com>, Stefan Wahren <wahrenst@gmx.net>, 
	Alexey Charkov <alchark@flipper.net>, Michal Gorlas <michal.gorlas@9elements.com>, 
	Marcello Sylvester Bauer <marcello.bauer@9elements.com>, netdev@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-amlogic@lists.infradead.org, imx@lists.linux.dev, 
	linux-arm-msm@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, 
	linux-mediatek@lists.infradead.org, Joseph Telaak <joseph@telaak.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_161551_826036_6F13605F 
X-CRM114-Status: GOOD (  15.28  )
X-Spam-Score: -9.5 (---------)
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
X-Spam-Status: No, score=-10.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Joseph Telaak via B4 Relay wrote:
> From: Joseph Telaak <joseph@telaak.dev>
> 
> ethernet-controller.yaml defines nvmem-cells and nvmem-cell-names for a
> single mac-address cell, and every Ethernet binding includes it. A
> device with a cell of its own, such as the factory calibration of the
> RGMII delay lines on the Siflower SF19A2890 GMAC, cannot add it: the
> common schema rejects any other name, and loosening it would let every
> binding that does not narrow the properties accept any cell.
> 
> Define the properties in each binding that uses them, and drop them
> from the common schema. Those are the 16 bindings with nodes that take
> their MAC address from nvmem, in net-next or queued in linux-next,
> ethernet-switch-port.yaml for the switch ports that do, and four
> bindings that listed the properties as "true", leaving the constraint
> to the common schema. Each allows the single mac-address cell, as
> before. The users were found by running dtbs_check on both trees, on
> arm, arm64, mips and riscv, the only architectures whose device trees
> use nvmem cells, without the properties in the common schema.
> 
> A binding that does not list the properties no longer allows them, so a
> board can take its MAC address from nvmem only where its controller's
> binding does.
> 
> Suggested-by: Rob Herring <robh@kernel.org>
> Link: https://lore.kernel.org/r/20261208160129.GA411475-robh@kernel.org
> Signed-off-by: Joseph Telaak <joseph@telaak.dev>

This needs a device tree binding maintainer ACK.

I see the Suggested-by, but that is not quite the same.

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
