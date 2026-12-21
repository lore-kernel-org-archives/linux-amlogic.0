Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E5460B3772
	for <linux-amlogic@archiver.kernel.org>; Mon, 21 Dec 2026 17:37:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fPh9ti9X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5j9yhui5W1nQ/NSzk1Tst7c93mSzTLLVFc58AgF3IAE=; b=fPh9ti9Xf5bebcbdP1pWmUNuWn
	9my40b/OQqxjSkBHJbClUUJnSIkZlrz8oXEU399/ml0IPhfJyuvuiVv9bvJRSHb62hqLambnhTbMk
	XLct9V47htDUo0wOEAdL3n7UbPrn05QivKuli7vF17Uoa+1ljgJK1rFw0Cz4bK3hu8JAvvgIqDrLz
	wBdByCr28YSVQfkzGWJrj8l1JCKKd7Ay3WRkcUwvgflbLhHWqQzSYjZ8lzpe4koZY/07RIowNLxBQ
	NxQFTAoDZcaUG50pqLC3iI09zQWgtrPtElN1wVFK+4eOrAhiJ1o4CKk90T8TSLT0lzMF/lxXUWYEn
	eeawIo/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKH-00000008lH9-1s47;
	Mon, 21 Dec 2026 17:37:33 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfhKD-00000008lF3-2yLw
	for linux-amlogic@lists.infradead.org;
	Mon, 21 Dec 2026 17:37:31 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3418877f8f.0
        for <linux-amlogic@lists.infradead.org>; Mon, 21 Dec 2026 09:37:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874648; x=1798479448;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/uK+6a8ruuEC5i1l2ebV4iMMfYnYd9mFS4OhW59vhzU=;
        b=hhBeCA/+bzF7svmv08MQCxKTtOW+6FXCjV87pl36HA3+ZUdb6V+WGas99cxN7uiptE
         VOsyuGnCAnevhaY1ojW5ZY+sv0KBI5xHnAZKp4LzB+fiaLx2GEI7xUs+K3DJyCos6apK
         fcwJPm1VXG90DfOisKOkPbPSZEHCeAN5PRZGJyypZ9d2mi4wLkiONZXCJJOE8wID0i63
         izhwwGG1UUdXRXwij2AHzdQMtMieciSqipzJEm3WXOItyKpG3zwni8yVqAIxh6rkZaIu
         ki6f44l3ZqPE9feRjQmrat36n+cQWHfiKAY6QWu92Rp/oeVkqNjGMfUVLbrOcKIqzQBb
         k8MQ==
X-Forwarded-Encrypted: i=1; AL+hErEpe8dXNg7mY/WmFnsnPXuM2t06RUQ3WXp7u8RypCL9J4uDP3wk0i1+CvQ5jSA8hmvlca2rfrrpTglAqFeb@lists.infradead.org
X-Gm-Message-State: AB4q+uGPFI0s3FN63kvUh3MPY2VcPGiFR95IK0sVUl2awgsjTw/Cr6G2
	xKoPhk/wJ8Af4+EhAZ1zFgpZFHE8HNpA/PVi6fUMECf7vx3SH+T3CWK3
X-Gm-Gg: AZFdTZfx70R/gShgi8QtbBGXuzlyYMaylE5IuJoO2vavUMxykteBOGEb5g42LreCmfs
	g7vmR/FJlfcIfZrjRV06X4w2RCZRuE2hs9s+wCuXjFv7eC/p15uMngR9lm7kyq4U5TBOJBoeYFw
	Vq3VTfXALwGqMNpIUORpTx7EbkDNMTWfLZxYGewGNxBiY/KFg5MlbSfNJa4s4J5lVriGP2/PqMr
	R6GNi85x3YHAj9yHqnwNARgaEpo+pN8SW1OB+5ZA1reUfQR7J1T8AIQF98MlGxpgKcJR5gJigr1
	k3uk+hyBZFT4Owx5EW45K1dNQnNAp+AFFctGValsHNXiuc7qevCFkCPBJEtRfJfsxeK4+aPu0Eb
	eQCUfkM0Umle2uyUmYcmyx23nLP+OWnNQWc5tHf043yjbPhiDdfyvm9zkwbQVIc+iW1pOuOEFlp
	TEQB7SI9NxsOQhPs1Be3Od0IOTZCva7eKlpdwM69qP0M2V99RA807f50eP2aapc04pZgxOTb462
	NVTjs8rptIKkUXzNKYltCJIrcVwNwaL3FGfTXc0HxGBAHMiJKeGcgsK1NKzdLBZfBy9zgMN+dy8
	sR8o6y8f0ulDsLG1W/eh7ocogKeRYvLgjqKZ2mm7LQFsT4iN09Srt0MDWe0PFBdagotYcnrZDlr
	NIwSU0A6Qyd1TUyXZsdLT4I+kFo9H+/YTV3uxHa+BXIraKUZJhRblNFofsIzeFBSa7rg=
X-Received: by 2002:adf:e00d:0:20b0:4ef:f30b:7d8a with SMTP id ffacd0b85a97d-4eff30b7fd9mr2671025f8f.44.1797874647519;
        Mon, 21 Dec 2026 09:37:27 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15324sm18915545f8f.8.2026.12.21.09.37.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:37:26 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Vinod Koul <vkoul@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Jerome Brunet <jbrunet@baylibre.com>
Cc: Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 00/10] Add USB support for the Amlogic T7
Date: Mon, 21 Dec 2026 17:37:24 +0000
Message-ID: <20261221173724.340681-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-266737@kernel.org>
References: <20261213112510.961141-1-tanure@linux.com> <sashiko-outbox-266737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_093729_751696_0C786057 
X-CRM114-Status: GOOD (  16.53  )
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
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all,

On 13/12/26 11:43, sashiko-bot@kernel.org wrote:
> Sashiko has finished reviewing this 10-patch series:

I checked the 8 comments on a Khadas VIM4, with v3 on next-20261215. I do
not plan a v4 for them.

Patches 4 and 5, the controller restarts before the USB 2 PHY on resume:
the order is as described, but it works on the board. In a suspend test
with pm_test=platform the USB power domain was switched off, and the
devices on the USB 2, USB 3 and USB-C ports came back. With runtime PM
the domain was switched off too, and the on-board USB 2 hub was found
again. I did not test system suspend with wakeup enabled.

Patch 10, CLKID_SYS_PCIE_PHY: I restarted usb0 with this gate off. The
USB 3 PHY init passes, and it returns an error if the PHY control
registers do not answer. The port state is the same as with the gate on.
No USB 3 device was connected in this test.

Patch 2, exit and timeout paths: the next init holds the PHY in reset and
sets the port registers again, so it does not depend on the old state.
Unbind and bind of usb0 works.

Patches 4 and 6, dr_mode: only the host role is supported, and the VIM4 is
the only board that enables these controllers. This can change when device
mode is added.

Patch 9, missing Fixes tag: this one is right. The commit is 140f074c3127
("clk: meson: t7: add support for the T7 SoC PLL clock"). I will add the
tag if there is a v4, or it can be added when the patch is applied.

Patch 9 is new in v3 and has no review yet. Jerome, could you take a look?

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
