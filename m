Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 625D7606A337
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Faf/8eI9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/ExQN+hQcKddcyuDb8qwN0NLLb3Dt4ewX9WVOXLbC+Q=; b=Faf/8eI931rIsQoWx1S1npjg33
	pIQNY7Bzc32HigzAxyHJ4HgIwDs0cJL57Hu6CaSuevV1IzCRxyVrOjTAmGWwjq7UgofjNeyg8mfEG
	o1HY2IaqHHCu/YFLA3FAjVsBgOKuE2KSuNMHpFGyfDbVMukC0eOu0cx/HDNFfQ6z/kQszGLd4ftaq
	yAPCyEHhP2vvBnBA3nxkMGKyhFqknMv+dEnkBckH2w4xGJIGNfaSjN2BT3L9MursGStIpoV9gzoab
	WqRfjRaG+ule4qAPY/igtxRL/pGTiREXtYHWrW/iH5BRh4QSnOpK0TYwu5Yp3D9IndIZu4BGwLyex
	6fl4EOTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx5-0000000ANBL-3XOg;
	Tue, 22 Dec 2026 10:18:42 +0000
Received: from mail-wm1-f49.google.com ([209.85.128.49])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfwx3-0000000AN9I-48xD
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 10:18:39 +0000
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso6151335e9.3
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 02:18:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934716; x=1798539516;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYGdhteVNkpy/OPkmJ+negu335EaPaPSjxitKJFNtuE=;
        b=Br5K58gH2cagWMYkAhHNO1cBjnbml/Nq6k52A59joHOKz6KtwXIEuIkYAdlS17QmSi
         QQff++IrEwLw/FW8YBPau1uvtiL/tDBVuhXP4hAy6WkTINVcT+KKhImBBhih8b4IGOwd
         EaDRTQpkKvP4XkrIRU5UoUlf/u6ZoH2adGw4ldpr0mI7FVYz93TdxEYZGKtxp1/35S2e
         heCaLYgoe8vPOh+wMFtMM1b6kiZ7yNYQez83ytNgxUqiZFe1PSGf5hwAQDkAmDWHGwdB
         MQWYwwBvO1Ly0QTkOgyc4TCeEiGAr9TmNNbBxa+BvNc6uDxiExwOsFP/ZE5A0ytBSLLe
         WcNw==
X-Forwarded-Encrypted: i=1; AL+hErHk2yoj9uLwdc1ELVzjXQ5heo0olhPGDb5VF1wDXFU2u6xBRheGa4IJ7oFvELQoNdt/31wmpQWZuQyZHhvo@lists.infradead.org
X-Gm-Message-State: AB4q+uGYdl7nKGVDKTd/j4D48az+DhnTpn+b6tx4coha+fpuMrQ6OaUj
	n7gh9knSwM8StDXMSv1y3QE+Dq2LcCWhiCngt7g36jFVedA2PZRQIniT
X-Gm-Gg: AZFdTZeN4IkefLJr1ermMbGK/DblpibEPz/UeYBtgaP45Jv4CNU5Arqi2nrAE2VVlJ+
	7y74C/Xu+gzLl/rSYSUbacv5Xs15axxfF/q/yR+MEbp9xYVelJwq5241MGbdAFCr605QcuM8q+D
	jVQuef73CiVT18QiGTb20uFoarlemTTo5PlXruCX+T+hvMZ41KIHdgFHZt3un+m2Au2iDndsayU
	i2M3+CNSXPHvHWlMk8/q8DFdrUiPD1hStrk2pByYY+KPFHDOxSEa1yJMz3fCJjI08/K2BMJiz+s
	XdXF1kTrf+DVGDW/8upK1GD6BT48lyPhchpzJ9yaJmwJCWcpOtQaV0enTA2aH5rBVi+yKXpD6NT
	SP8a7BdkkVb1CRECPiiidp4kTdeXyeYLXg/c4I3hXWqMR36UIkkOLyOIeCfgaXImn9mVpVOGawp
	zs0lLFJJHSmH72ZMDZlHvQRw64ORyGmW69GVtzMLmydzzDhAQo0bXjdteGuC+rz1yt1rmDK8eJc
	rqP9roJ+5Um/Y1y2oKpNgn4SgArrohoejdbRLIqLJ7dZyJLTeUtKouMwIWiLLT8srCK7p4CyqYn
	IpF7Z6DA16PAQoIOJCpOqCITdRmYmFwkcPsUil/9f0p9H8u2Frq9NIfOG7vdQ6/AytZmySK2vHz
	MDGA4RW8IN+nYkHOG5X3mHKSQ70zCuVZnejAU8thlTFV+JA==
X-Received: by 2002:a05:600c:c4ac:b0:4bd:97b3:51e6 with SMTP id 5b1f17b1804b1-4bdcf8f8c55mr29308755e9.35.1797934715910;
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8187493sm5663068f8f.33.2026.12.22.02.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:18:35 -0800 (PST)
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
	Heiko Stuebner <heiko@sntech.de>,
	Hanjie Lin <hanjie.lin@amlogic.com>,
	Jingoo Han <jingoohan1@gmail.com>,
	Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
	Shawn Lin <shawn.lin@rock-chips.com>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 0/2] PCI: dwc: meson: Raise N_FTS and advertise the matching L0s exit latency
Date: Tue, 22 Dec 2026 10:18:33 +0000
Message-ID: <20261222101833.543058-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
References: <20261222-b4-pci-meson-n-fts-v3-0-5f84858b41d5@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_021838_029116_87CB788F 
X-CRM114-Status: GOOD (  10.22  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

On 22/12/26 05:04, Igor Velkov wrote:
> Tested on one board with one endpoint, at 5 GT/s only.  I have no G12A,
> G12B or AXG board to try it on.  If you have one and see a device drop
> off the link with ASPM on, please try this series.

I tested v3 on a Khadas VIM4 (Amlogic T7), with the T7 PCIe support I
am preparing and a Samsung PM951 NVMe at 5 GT/s x1. The PM951 supports
only ASPM L1, so this does not cover the L0s case, but I see no
regression:

- PORT_AFR reads 0x1b2cff00 and GEN2_CTRL 0x000001ff. As on your SM1,
  the common clock N_FTS field (bits 23:16) stays at 44.
- The Root Port advertises an L0s exit latency of more than 4 us.
- Link up at Gen2 x1 with ASPM L1. 427 random reads with pauses, a
  1 GiB sequential read, 10 NVMe rebinds and 3 suspend cycles
  (pm_test=platform) give no error, and the AER counters stay at 0.
  Read speed is the same as before the series.

The T7 support needs its own match data, so I will rebase it on your
series and give the T7 entry the same N_FTS and latency values.

Tested-by: Lucas Tanure <tanure@linux.com> # T7 (VIM4), NVMe, ASPM L1 only

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
