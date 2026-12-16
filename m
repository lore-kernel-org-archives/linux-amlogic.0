Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 572BE606A31F
	for <linux-amlogic@archiver.kernel.org>; Wed, 16 Dec 2026 08:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pppBNTeJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a4INce/5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSIsBA9k
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7CRZrO/MprU3Hvx6ViUG4aPk4HKkDP0QXlBSnXtscv0=; b=pppBNTeJfChKiw37jY+yUWIUkA
	A/vijznOVF6AEP/qoLnPhMdRtq4y9AOTX67e6lsk1EgGQL7Df5ARq5YMdoDWo/OPGBgBaa9vSONsP
	2oDA+asNEOAuR88Sdfmr/XRQgHn1zfaO+jp156vJHXCK0A80EadDol/99unY9hzXhe7+FguIKWCHg
	+xb5JwJ/xtFGjB8RarmPIzVDMQohptlI2hzhPfrReKHWloCdQmbJVrcXRRcHcXjkOfAFpAZykK/UI
	t/xaRp2WGKkGvauu36NOsPtZHcyUN2fYMUbio1o40c6mg8lUim2gnMCUQGtudXbGgopt0J8W8Fki1
	/Nk2SY0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkqr-0000000D2C1-48N6;
	Wed, 16 Dec 2026 08:59:10 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdkqp-0000000D2B5-0o32
	for linux-amlogic@lists.infradead.org;
	Wed, 16 Dec 2026 08:59:08 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8B7g01859978
	for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:59:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=; b=a4INce/5U/gmFP2A
	fG/iMwFooxZ6co6m12tMKR156W7sbTE4aPjH8LeTVeyphMkkMUzNWgDQuhytWf8Z
	DZlEzDBo/uDucPEdW8XDWIPiYQ8XadXGu8t1NknVc+NYE8BUTasqO1HzU2ag+uwY
	0ayw1gZEA40LyG/iN/7efWleEVIOihJUJAVcCg849ooq+ZsetZA6PB1hApAS/1kc
	Rs0OUrvYQaQls0V2gpOUJLawNhiTzWKAw96WxzzF3LitS2dOHSTRaeYSrbU0OG/P
	D1JAE8XU3OmkW9kD3HaNKF0h3gC4fU/VkpdJA0laLjlMoLV4I9yB5/leDENGmdRX
	dQIOXA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn52ree-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 08:59:05 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b3fd219d07so1719777a91.3
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 00:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797411545; x=1798016345; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=gSIsBA9k5+xJfhT1hCPSDj/cAONIGOtAhRKOd9NWwq01Q87N0cjWUhh27HzEk3UfQd
         y0TYRRTDsjqRET8vOrBtZEBGjCRg93dddqle70QcuXhdfabohyIUrgISdOVhOEzjGoYj
         AM0AU+reASuviqGOfFQGn/rpeMZDcZJVCFmGWnDYoxE2YqT3908/b0zIsmBms94KU9+x
         0zpwxBWWYWbOlfQuk2Pyl6CM675LciLWWtJAIitQbut1lijht7v4orF0wXX+3kZrYcIz
         ogU9KPmwWAedtLKaCN6ZiPs+g8BlVETbCmUDK6u8IYmMOJcgi0kn2TlQpBXvkvAZahsR
         eU1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411545; x=1798016345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/MWqnUwmHPT5t9yde1CNmbZgufnkLHRfkLEV63oVNM=;
        b=T2VTh9tSoE8IjBFiMq5n9xEvRvsT3a5MGhwF4Ns7nlMXV7wQ9O+85QfqaHANA1mQIm
         FicdRTJNblgo/UywD1CPq4k4SsaAuS/YWZXtpsNwqecnj3ZFGdz2PKCuZhfZa3IPQeaf
         fRait8GCh87Fe4Kam0LffW4vz5D7d7LHXr2r7Y/90nciifDPvYtsuFYeGbqUCBPsg59m
         HOBae0G6SQOdMD7jld5CPvw9t1yZn08eMtIUmpSREaLWChwZIKympqLruu7VxuZ0JKMj
         2s492cOoR/5zwP7RGQyq4VJtma0NNsGf213caH4HVqfh8I0/zMQVYsG8IXniwXyFMeUy
         oV7w==
X-Forwarded-Encrypted: i=1; AL+hErHT5nmrtuV5O2hTY7ckkmsk3lZ/qaKO9zVIsTOqdB7ZSyOCYKOeXhDF7X8oQQJO7lO2m3tUY2HFzyhsdj6d@lists.infradead.org
X-Gm-Message-State: AB4q+uF52wlHz5Q4A/il63teUB0S42BYBXYDiYfk5WFMcuZr8lqUwSrR
	cPTLilX36I1gOzIwPxGBz21YuuAZmcY/S5DKRRtdnZDNz2qsLbvGkgkAeaeCxH4oqeTcOmNNgad
	p04MTfq7LZ/PDtgF7Z27pKNs8QTC24opgGGTebQYWPXs1qhwdxqsW5myt4jfXTR1xok5UrRRm1w
	==
X-Gm-Gg: AZFdTZcnk+jZqGu3Zqwttu/BwYPD5716m/umnG+kFyftoqa2GdjLMMw+Gkvo7TnmBfv
	nKGauIQATDFn6aE7zW2Yv22EO8l9+qJgVrt0vAxZS6cdZki80hqfvcUZQ1tUOG/vxPf7vqzAVHY
	zoFJhgnRWPMddnTWr5rhkllCZ5MC3BaMJtGEjtlvObBHT5sPO70XL6NAQkkQwTtW+kYqFo2T3sP
	Z446qOEsR0HfC2jUst3MKXos14k8zR9EFnDLQKoAqrWCYrolYbKhx5RWnPdpKTePy2fmjc5WS6B
	ODjryJpMLGwV0ldUeY5Wh4WCIqwZj2TvWdqGz2DGi36g91q+FOzXmkHuw2urBcyBciq70la1FrM
	FLc5E3EWDqkIVWBvx9dOryoO7jfnxwVIwrbt+UV0ZT7nXTl0BxqQSUoYNQBo9Yudyka07sI8am4
	FmamemHPVhyin40fEvmg==
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581044a91.38.1797411544772;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
X-Received: by 2002:a17:90b:2810:b0:3b9:a25:a2f7 with SMTP id 98e67ed59e1d1-3b946194975mr1581014a91.38.1797411544166;
        Wed, 16 Dec 2026 00:59:04 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79be2b51sm4580800b3a.28.2026.12.16.00.58.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 00:59:03 -0800 (PST)
Message-ID: <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:28:57 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: iav@iav.lv, Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>
Cc: linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
X-Proofpoint-GUID: Y3arames3CjHeTqqWN_686UxElVqGSdu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfX5thdlrakSNZy
 xKgnzYWmmP+04v44jJ3izWgkbiNwPHj9n3mSq6QXuUAW9zNMf51XPcDekZstfMvsr+xsjiLVWLM
 xQp7mSbMUbo5KTYokiVGhb4xakPDHrw=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2252d9 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=wkeGY2_SnpJRKNgFY54A:9 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNSBTYWx0ZWRfXxNCdbmMB3boS
 KqA/YbZfg66xpEunZxrBREC5zqpolVagBCs8T3GHAs/KTvC63EoRYW9igVInCf91aAnZJLsXNLe
 2CCg9fsIvUMR8XOJv1ROkIyoF/uWkqNMq/JIVM7BJ24K47AE55/mBXwVmQU0ADOufPwyeklwZZc
 ASRzOJSvqsYxwHC/wmFD3QbXPnOoBaMtK2tIOBzkz1LuOAU3UFvYvLciEeiuikQSnXF2KPZJrpA
 rOlD+KkfZcrz86s5lJzjsL8u4IBXww+eyIqob2cU7uoHklp6VfYnNYh77H2byKFfoKk07ACDv47
 K1XNueUMWcYXB//Jon4FaZdRyEpom0+YDXTeT4MA3wcKPT/mapFKgtyk0DW8XsyUF67DzVD30T+
 yYkaz3Mr410j4T3N4lnbAZvsKPAglRAUNeLCvf5seCyU/Z5XPgauV4HCmzmVIjgIXw8WwzOa2H7
 qmeZbI6+lasTIY1UFgw==
X-Proofpoint-ORIG-GUID: Y3arames3CjHeTqqWN_686UxElVqGSdu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1011 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160035
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_005907_246022_5CB5B8A5 
X-CRM114-Status: GOOD (  32.66  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
> From: Igor Velkov <iav@iav.lv>
>
> On SM1 the controller sits in the PCIE power domain, which genpd
> switches off in the noirq suspend phase.  The driver has no PM
> callbacks, so the controller comes back unprogrammed and the first
> config access to the Root Port after resume hangs the CPU.  On
> ODROID-HC4 (ASM1061 SATA behind the port) s2idle never returns
If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
domain.

- Krishna Chaitanya.
> .
>
> Add noirq PM callbacks that call dw_pcie_suspend_noirq() and
> dw_pcie_resume_noirq(): suspend broadcasts PME_Turn_Off and waits for
> L2 if the link is up, then calls .deinit; resume calls .init, programs
> the Root Complex, MSI and iATU registers and restarts the link.
>
> Set suspend_poweroff when the controller has a power domain, as on SM1,
> so that suspend enters L2 even when D3cold is not possible.  Without one
> (G12A, G12B, AXG) the generic code keeps the link up unless D3cold is
> possible, and otherwise runs the same sequence; neither case is tested
> there.
>
> Send PME_Turn_Off through the apps_pm_xmt_turnoff bit of PCIE_CFG0
> in a .pme_turn_off callback, so that no outbound iATU window is needed
> for the Msg TLP.  Bit 12 is apps_pm_xmt_turnoff in the description of
> this wrapper in the Amlogic A311D (G12B) datasheet, where bit 7 is the
> app_ltssm_enable the driver already uses.  I have not checked AXG.
>
> Fixes: 1f8607d59763 ("arm64: dts: meson-g12a: Add PCIe node")
> Signed-off-by: Igor Velkov <iav@iav.lv>
> ---
>  drivers/pci/controller/dwc/pci-meson.c | 37 ++++++++++++++++++++++++++++++++++
>  1 file changed, 37 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pci-meson.c b/drivers/pci/controller/dwc/pci-meson.c
> index 627470c83bb5..5de3833ab553 100644
> --- a/drivers/pci/controller/dwc/pci-meson.c
> +++ b/drivers/pci/controller/dwc/pci-meson.c
> @@ -9,6 +9,7 @@
>  #include <linux/clk.h>
>  #include <linux/delay.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/of.h>
>  #include <linux/pci.h>
>  #include <linux/platform_device.h>
>  #include <linux/reset.h>
> @@ -27,6 +28,7 @@
>  /* PCIe specific config registers */
>  #define PCIE_CFG0			0x0
>  #define APP_LTSSM_ENABLE		BIT(7)
> +#define APPS_PM_XMT_TURNOFF		BIT(12)
>  
>  #define PCIE_CFG_STATUS12		0x30
>  #define IS_SMLH_LINK_UP(x)		((x) & (1 << 6))
> @@ -401,9 +403,22 @@ static void meson_pcie_host_deinit(struct dw_pcie_rp *pp)
>  	meson_pcie_power_off(mp);
>  }
>  
> +static int meson_pcie_pme_turn_off(struct dw_pcie_rp *pp)
> +{
> +	struct meson_pcie *mp = to_meson_pcie(to_dw_pcie_from_pp(pp));
> +	u32 val;
> +
> +	val = meson_cfg_readl(mp, PCIE_CFG0);
> +	meson_cfg_writel(mp, val | APPS_PM_XMT_TURNOFF, PCIE_CFG0);
> +	meson_cfg_writel(mp, val, PCIE_CFG0);
> +
> +	return 0;
> +}
> +
>  static const struct dw_pcie_host_ops meson_pcie_host_ops = {
>  	.init = meson_pcie_host_init,
>  	.deinit = meson_pcie_host_deinit,
> +	.pme_turn_off = meson_pcie_pme_turn_off,
>  };
>  
>  static const struct dw_pcie_ops dw_pcie_ops = {
> @@ -429,6 +444,10 @@ static int meson_pcie_probe(struct platform_device *pdev)
>  	pci->pp.ops = &meson_pcie_host_ops;
>  	pci->num_lanes = 1;
>  
> +	/* Genpd switches the controller's power domain off in suspend */
> +	pci->pp.suspend_poweroff = of_property_present(dev->of_node,
> +						       "power-domains");
> +
>  	mp->phy = devm_phy_get(dev, "pcie");
>  	if (IS_ERR(mp->phy)) {
>  		dev_err(dev, "get phy failed, %pe\n", mp->phy);
> @@ -477,6 +496,23 @@ static void meson_pcie_remove(struct platform_device *pdev)
>  	dw_pcie_host_deinit(&mp->pci.pp);
>  }
>  
> +static int meson_pcie_suspend_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_suspend_noirq(&mp->pci, false);
> +}
> +
> +static int meson_pcie_resume_noirq(struct device *dev)
> +{
> +	struct meson_pcie *mp = dev_get_drvdata(dev);
> +
> +	return dw_pcie_resume_noirq(&mp->pci);
> +}
> +
> +static DEFINE_NOIRQ_DEV_PM_OPS(meson_pcie_pm_ops, meson_pcie_suspend_noirq,
> +			       meson_pcie_resume_noirq);
> +
>  static const struct of_device_id meson_pcie_of_match[] = {
>  	{
>  		.compatible = "amlogic,axg-pcie",
> @@ -494,6 +530,7 @@ static struct platform_driver meson_pcie_driver = {
>  	.driver = {
>  		.name = "meson-pcie",
>  		.of_match_table = meson_pcie_of_match,
> +		.pm = pm_sleep_ptr(&meson_pcie_pm_ops),
>  	},
>  };
>  
>


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
