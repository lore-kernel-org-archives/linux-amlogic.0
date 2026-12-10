Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D819606A31A
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 21:35:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Sjidiv+B;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Y/72GxIy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1FB/dm5Cett8y3YYbOFLuc2mryqh+tmuYSl2tzPIm/U=; b=Sjidiv+BSlGTIO4n5fYnYHcDZ2
	T+lb9cO/YGmqOKLPCqC9uTMkkfL5dZOxIcKKtcq0x6D07zdmaQOMI4hTYpRE4FdtgZfh3Mw1a63pG
	x0qZwUm1n0L9GL8WszMR2g1enGILRqp4rPoy32fAaMbWP648k24H7ltN5nf0CzWsKA1aN5MW3HxH1
	xzqdRvl4MaU/ItKMd+TlQz0DQ1EKkyzhZV9cnWKNEwT+IePL96MxMYMGEX6LbENlbbnLSgyWaNjMh
	6NUdsw73SHm8yeRs+lVBRuB7PiPHWPoT4n1PQGIoUheW8vgziyexz+HUObUNqnN8QN/H3Kmxcbg30
	Uj5Lfttg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblnR-0000000Ghyr-1vxz;
	Thu, 10 Dec 2026 21:35:25 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xblnO-0000000GhyB-090L
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 21:35:23 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so142952f8f.0
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 13:35:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796938520; x=1797543320; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
        b=Y/72GxIyYYJgxD3MjC/CElHv2UkscbdYkDUyETUsbF5GCrflLc+I7phrWRrQIJRrzu
         klD0jDpdN8Zp+0PiRRKJeRZjaWdH/oJrehSp3aYuaQyxQJsKGLDJSLox8ZuFrb9+2fw8
         VI6G1GVf63W7OPXefibeRPlx5Nfw9fLIrW78pyM7d6sIv1cQEql0rzetnv9cjkh8EBOy
         waKVxXe1NyImKTc3Qh/yguVSMoPXBWCkL2Cw0grIdkMNdUd1RWwHBM2QK22XdZzL86DR
         hxqPpAKumADS7YsIEZYMmCBRJ5tAxLtOC4CTbmL3O3a54XJdEahARtEbZQ4xsqM9U2tD
         r/Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938520; x=1797543320;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=slQuC3Cd3rRLcyUU3sPimJv2tBJWRpse2d2SbfucTx4=;
        b=D2hNYhnQKNGKRUDp/hgECUbL44u29DLf1hkuQCdiB54I47gAaJEQShQgyoTjexDMOy
         dY1qsSlqvcj61wzYC4O5h9Pl3d9ft4MnnSvSjSaGS0IzbjGJI549Ik4Ok4xdzn4yC2q4
         sYPx7T5ta2VKSj5Dbif9hkayExfAL73mqc0FFo0hfCRXsA5JvG9PwGSpOiuXXmqZOV/f
         SotKarPdw1Fvrl9+LNGY+Jh9Ye4J8QH1yvRL4AVUm/mkgxvueR1ggERiY+sr1BxAltXH
         1Fqs/kOp7eLwdbsHtEsNmfRm154K1ZOrieR/q4798T9RmLytSekLNf8rn7AZmtJgZMgC
         eLsw==
X-Gm-Message-State: APuU4Z8XAJiknorEnmM2Z14nF0ZW2RO3biB6k3Xs+UqgKqnY48qraJh7
	VLifDRDN0P7D7WH3bH6lNtv8DwvGoTLHe18AVxc2bMFMdjGILSY0aM7TIMY5ZRQ76Ew=
X-Gm-Gg: AZFdTZfY0CMw7/A7HUSSu7xJbo96zHE+ZGwojFEURx6ybOFfcrWYTe9AInB3u7vFovM
	KnlJo5G6/oSgxBdE+278nSFGTuxTRE4WxHCi2a3GzVOs6mQun88bjrW9w7CNXjEdiorifStYEd6
	dh8OWsFfWYmX95FHy/n1BhagiJle84KL/trnw3n9qvWq2igizxDxTxh+Zj/X0AT1l+e4KX1fvOF
	1XQax8jmfQHmh7N/RM2xNA5CmC8WL/9W2X+I7FA0J9PwncYp94+kkrkr9feDLvAi/7dlP9nUZcd
	DcliNhH3IBoRY/oSlsCiREOxh7hGuMc/X1RFqRgcGtgX1hpWHfLb32nOIhn+Z5zPkT9Tj8ZhG9G
	JImNAQy5Txj2uW9HqVPSWZKBVIPmRBeoLMAPNM+wzXT3ACMWRyz515/cAEdEON/NQESE8ERFfou
	IMu/zhxyaMcH22ElVPs5mTEbYEIRR6w1DxTFmKpY2XXPMVo0r5aXYnyOvb4KQaWzyIT1svk2JFi
	pBT2dqN7OBwmx3HHW6yKU3RvERFdoT6dvaFJPotKgB9FFn+o7I/3RBqQ8c1HACaQW66xd84sh5M
	HeKMWOtp8nKEap+yzxLSITSflpcCITJGmqEjXiGkvIm21HAUOao+Gd8xbcVvrqq4I04nbFo/eB7
	pGGx2y817RLSHLbod7oC6bK75fsgkZzcZyJfN
X-Received: by 2002:a05:600c:c173:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc27b8fcb2mr10198225e9.20.1796938520058;
        Thu, 10 Dec 2026 13:35:20 -0800 (PST)
Received: from macbook.tail959722.ts.net (host-95-246-144-141.retail.telecomitalia.it. [95.246.144.141])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm1169185f8f.39.2026.12.10.13.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:35:19 -0800 (PST)
Date: Thu, 10 Dec 2026 22:35:18 +0100
From: Carlo Caione <ccaione@baylibre.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-amlogic@lists.infradead.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
Subject: Re: [PATCH v2 1/3] arm64: dts: amlogic: s7: add the SCMI firmware
 node
Message-ID: <axsaSV8hdzM9GJ9Z@macbook.tail959722.ts.net>
References: <20261210-upstream-s7-clk-dt-v2-0-1b6840d5905d@baylibre.com>
 <20261210-upstream-s7-clk-dt-v2-1-1b6840d5905d@baylibre.com>
 <sashiko-outbox-261409@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-261409@kernel.org>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_133522_112694_0FA4155F 
X-CRM114-Status: GOOD (  13.78  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 15:11:50 +0100, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] arm64: dts: amlogic: s7: sram@50f6000 omits no-memory-wc in
>   secmon region
> --
> 
> commit 33cdd9c318a380e85f7da9f51a1cacb6be520d2a
> Author: Carlo Caione <ccaione@baylibre.com>
> 
> arm64: dts: amlogic: s7: add the SCMI firmware node
> 
> This commit adds the SCMI firmware node, its mmio-sram shared memory
> region, and the SCMI clock ID header for the Amlogic S7 SoC family.
> 
> > diff --git a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > index 64440df4f5426..69dec312e7d6e 100644
> > --- a/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> > +++ b/arch/arm64/boot/dts/amlogic/amlogic-s7.dtsi
> 
> [ ... ]
> 
> > @@ -109,6 +110,34 @@ xtal: xtal-clk {
> >  		#clock-cells = <0>;
> >  	};
> >  
> > +	sram@50f6000 {
> > +		compatible = "mmio-sram";
> > +		reg = <0x0 0x050f6000 0x0 0x100>;
> > +		#address-cells = <1>;
> > +		#size-cells = <1>;
> > +		ranges = <0 0x0 0x050f6000 0x100>;
> > +
> > +		scmi_shmem: sram@0 {
> > +			compatible = "arm,scmi-shmem";
> > +			reg = <0x0 0x100>;
> > +		};
> > +	};
> 
> [Severity: Low]
> Should sram@50f6000 set no-memory-wc?

As long as Neil doesn't really want this I'm going to keep it as is:
this follows the existing Amlogic SCMI shmem nodes (C3, T7) and the
region is only accessed through the SCMI mapping.

Cheers,

--
Carlo Caione

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
