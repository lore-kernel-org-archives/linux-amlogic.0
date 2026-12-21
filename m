Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB892606A604
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 18:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mso0wpra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=q+C752yqOnjgqpmFpAJ4P9mVqC1lG4sCtTHOdUvhpmA=; b=mso0wpracfTAzPhPjgQhPbdblR
	pYXpXvVhoZ60IaoV6P5iAuHvoyhYcFSCmTbwk3rztw2LeRLReJDrlnUrxODO+dhLVgDasEBrnq9pG
	BLuKlIfEjoklLEe+j/2olDMz2FlQsBnQDQRwRdH0xfFA75aXN/KfvvJap/zuYCgy7cdv7JMdeRrTw
	PTc8BAjLdlLw/tHdEd8gXO5rKO+cdPBfI4MEWvjH/LpUWyBGc/q1P+3VEdcwLwjfooqIbjJJFklj1
	wU8YxUEl8tyjEPxsinSSb8gdkpy+PFI2B2DWQ5sj8JxItDslrpgq0ChpqjpneR+Vmb/bTIP/LcePL
	XmZG7VmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi0W-00000008vrv-1ECs;
	Mon, 21 Dec 2026 18:21:12 +0000
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfi0U-00000008vr2-1Mec
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 18:21:11 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso364835e9.3
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 10:21:09 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797877268; x=1798482068;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NTzFXya0Cn8uhJ8+tEYsb7+r3cy5gH0b+SEXgw7Ql0s=;
        b=eXvO8OSZEOLzo9U6GFe+R/3roTwxyUNJOr3PYs5LbXU90cGnnbXWNfqtbk76V0naqP
         mNfo3UscdV/YK1EtyNPov8V+B2v17OM0E9XvSPL2i0HuTyzaP+HkErEVLhUrrRf7pvK6
         dxGjFR5Yv6zWNdv5bt1/NDdX2iUHn9HFch0ixXS2Mb9xdExpfbGNZ+r4nTPnShYnKrvZ
         6gHVqKTy6tw2DVKtV0ksRbM1tJcpl4dhLEcyWqvz8QhuFAeIczQpd7RHITIWdAWb2UAF
         ADZgg+PDNlhksqWZ3Pbq2Jjd6+6OAyKgeUeW57crJb1c7K6RUU6dgoSED/I4jjEknqCg
         +V0Q==
X-Forwarded-Encrypted: i=1; AL+hErE63RNuaZFVdedw8jM5Le7ZckiNFGEe/29e8G458wbJY1XdxQuCQZ5pUbpg9nEQfZxwReLTWOnfa/9DdTAL@lists.infradead.org
X-Gm-Message-State: AB4q+uF66mYKcxfL7ubtlOwci8GHAwnA7tgrBtQmaZt3S4hR7iLJq/zd
	B793tNp2/+xMOa7WRDUREX8vT5VzCpdbsqmu6R9c3CL54Un1IZs33nIJ
X-Gm-Gg: AZFdTZfkGPue1evb+kx3px1CUl4yqClwz9tTrSW+6iN8yZAagJ34+p4gxTRHzOeBLsP
	J0RVyAjrXMJWk8e5qQ9F+io8cSg5D663y8W7aJP7DjYCobFx3VaPfpG1fIzaFJPncolX8x6411Z
	zfdiUMW6hK7MZkyQyAWKdYt+T5s/b9vveTS13kkJjssZhLgIVK/hiFwZuUHB22OjE9gIgGgotYQ
	GZ87WeEQnvSYlOfsgHUkGF7u7pFw80bn9jWcmIO7OyY93tlI+iUoZaM/piDi1/34TDAQ5iVkh8R
	d/N4eqaSwRQvMugo4oEo9llXKSTmWLdpZRfIz6LAgr8RdJ7UfLoPse9MYd1Ki+Py45rp8RvvG1h
	7HAItxuEidKVunrIQJ6Wpeiu9U06qhGptau71M3TBqH9UemWtZYmZGPfrzhBHwEqo+oiptNffTT
	SaNgfjqVUxlunYBditnX/wB0ya+Sc+A7/0X5olH3R660bgmJfeTUBpSDphDV5RCZKFqgUVpnVDX
	dJd2mxvDX1rUCWCM3J1HVWe50H6Hu9q4GwWpKbFD1jFDsc0t4eDTrXc8KJC/D7b0tBf+zX/PCHg
	Zpi5wgG3UsLsdvdGQUlykTS33jKLRtKY7BqIiZ91lSMtS7CJTJuq6u7rQaareuMrGYSq5Pvzs3K
	wSTavgghry41Uo50GDKTkQ71iyxDDVvE+uXWk8HrB52p31w==
X-Received: by 2002:a05:600c:314a:b0:4bd:940b:dfa0 with SMTP id 5b1f17b1804b1-4bdb258b276mr150919075e9.25.1797877268107;
        Mon, 21 Dec 2026 10:21:08 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm211400695e9.10.2026.12.21.10.21.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:21:07 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: meson: Add system suspend/resume support
Date: Mon, 21 Dec 2026 18:21:05 +0000
Message-ID: <20261221182105.634263-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
References: <20261219-b4-pci-meson-suspend-v3-0-f4496cfb7be6@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_102110_405267_8C13CB74 
X-CRM114-Status: GOOD (  13.13  )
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On 19/12/26 01:17, Igor Velkov wrote:
> Lucas, patch 2 changed, so I have not carried your Tested-by.  Could you
> run v3 on the T7?

v3 works on the Khadas VIM4 (T7) with a Samsung NVMe in the M.2 slot. The
kernel was next-20261215 with pci-meson.c from next-20261218, your v3, and
my unmerged T7 support on top.

With pm_test=platform, 4 deep suspends and 1 s2idle all passed, one of
them during a 1.5 GiB read. genpd switched the T7 PCIE domain off each
time. After each resume the link was at Gen2 x1, the first 64 MiB of the
disk had the same SHA-1, and there were no AER errors. I did not test a
real firmware suspend or hibernation.

One T7 difference touches patch 1: on T7 the APB reset puts the PHY
register back to its default value. So my T7 patch will run
meson_pcie_reset() before the PHY power-on, for T7 only.

About the L2 timeout, you asked if the T7 glue or the NVMe is different.
Bit 12 does work on the T7, but when the link starts in L1 the bit is
cleared too early. I held it for different times before clearing it, with
the link in L1 (0x14) at the start:

  hold time       reached L2 (0x15)
  none, as in v3  0 of 5
  10 us           0 of 1
  100 us          0 of 1
  300 us          0 of 1
  500 us          0 of 1
  1 ms            2 of 5
  2 ms            4 of 4
  5 ms            3 of 3

In the runs that failed, the link was still in recovery (0xd or 0xf) when
the bit was cleared, and then it went back to L1. In one run the link
started in L0, and there the short pulse was enough. Reading the vendor ID
of the NVMe just before the short pulse did not help (1 try).

Could v4 keep the bit set until the LTSSM reads L2 idle, with a timeout?
These numbers are from one board and one drive, so I would not use a fixed
2 ms. I can test v4 here.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
