Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA2D7606A31F
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:58:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KYZ747Oa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=o8vWQ7HIkkRsE+qU7Ez7SHpfk5zla+ga/esf4Ra16ak=; b=KYZ747OaeVaI0aMm2phgt5NxBh
	BVZhVqCoQFNEhk+cQ5Hp6uhjqqcP2sxUR3JUvCFQ19FvOLFA/xEoJz/V90W+bJwKCTMFBx3TCMpZ2
	vanlqBJockpkz8LMLd8aU8UP5EMtZbf6UoESy0fl115/pNFpPvjKDm7owTerhphA/ucH6Df3WyBgK
	2I99mrbbZw8lkFmaebYdwZzoynXkK7XQjbEAbikjW4XVjfo+DIf7UQqeWFpKDz8Liphpn26yX/Osn
	ILSbJ+osmm1lRTS/S0zavlcHcr7aOoHoDELmRKAkABW6P/0cKPCmzgisoMm+GYs6QZe+44DegGOEl
	TiQlCdnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbTK-0000000Bmmi-2gY5;
	Tue, 15 Dec 2026 22:58:14 +0000
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbTH-0000000Bmln-2h13
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:58:12 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so11465765e9.2
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:58:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375490; x=1797980290;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AAdl8bm+hUB69ic0n5r7MA97fz6fotg3gqe635oOCpo=;
        b=hztOrfN2IlYNuw06Fj9zb9o1NglQWzurcYN7F1JhXQ2vktz/lMS3SWjhK/DFR00W2f
         LEs7o61Yni0+AvJenccaXq2WjbFbKSWzBGKlzKWKCx9vqbUuIFoRXOBKdNCVUenyLO+0
         hbKedyPX0Wso+dVB4xSfocwtZB8n3M81w4yqJg7nA150qVUtUCKAD9dZtIlCyUvmCuHB
         Z6crGNImoYZovmkDEV3VqPZm84QdoD5Al4fmg7K/ArdLjrSLke/3ZMlRBQwCVEHIBBzQ
         DlRw9mqh//B2BjEpuqHEcsy4vagWAh3tSbHrt0nKUeYdqLbR0rlFk2GDTR20HsJ0j1ce
         2OmA==
X-Forwarded-Encrypted: i=1; AL+hErHG+GtspfQOmg9roRpDYOO6CZK2nHNQzS3JxkFtdwEp6XpOJPbsP6HWgVvIu55l3MKhzfot4hNSLkMT6c52@lists.infradead.org
X-Gm-Message-State: AB4q+uELNiQtO3b6n4iwZ3ATVGsme6hu0AtKzaEi2QU3IAX0yCKAuBi/
	CyU97nSyiymGrZ9X6GICymbwcXy+afR3OQOQJfvu4m+Ys7BsyzZWlWEP
X-Gm-Gg: AZFdTZei4XfObD/CmLDC1QMeQOrUYyEjMBvYNgv/qWjUxlyGSSxFpKh+cPVPyG+CZjS
	JP+ZK8h614xBWpJOMMGSPLqpr7MAgqhbctH0mMRsb7z0VVWXNsqGvN+Mq8yp2fRqatgpHS+f6oV
	/BQMwbdjpfKub0OhRJO5u3DlQ9d9Rz8T6oK/CnVHMdBTk6oVdkw34mHjJ1qmCizrvczDPxQmaOe
	j6mU9j0Y//QNxoLHifAhl59MjMSQYYKGSXiCKJYIDXFNXFfxDF1AaJkQ6YXn2SMyYQ2CIdTCBdz
	tsLZqwpTPogj2rWyappCZZHqAbO7qkZOPsQvbjHscF9lS0s8ZCFfV7pibk5Li7hyG3dAr8llmSy
	u9UbBNDCyntyOllmCrJX/7XMBvDJOmIRDc4TlS9bMh5g0N36PpXf94kF9TBB1kq3woXg3SdIfZe
	YaNK3HHSS4u9jvxSolFyKn/tBzFRw6SvO+Mvfu9UOdv+k4PQJqCidAQEGiRxcGzcz9ScVc5e9Xu
	g/oMmUBPrmDcnXVGbusoEj//uuK+A3VZotxnBTTuhWL8vrnDLywlAhYBLBQR8oCFcK5F4r+7Pv+
	Yif/TEpgcqGfHG0PTdZhjMu9luieCzrMS940rOqIOpJ5aL6xxfEchM+GkqbM/0Jc5Vn7v3mfBwE
	9H44GfV/prbfp6ifgbrfM4pCS
X-Received: by 2002:a05:600c:83c9:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd936c9588mr7355895e9.29.1797375489682;
        Tue, 15 Dec 2026 14:58:09 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm273577235e9.4.2026.12.15.14.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:58:08 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Andrew Murray <amurray@thegoodpenguin.co.uk>,
	linux-pci@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
Date: Tue, 15 Dec 2026 22:58:03 +0000
Message-ID: <20261215225803.459886-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv> <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_145811_710167_E017AE8C 
X-CRM114-Status: UNSURE (   9.97  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Igor,

I tested v2 on a Khadas VIM4 (Amlogic T7), on next-20261215 with my
unsent T7 PCIe support on top, and a Samsung NVMe on the M.2 slot.

With pm_test=platform, genpd switches the T7 PCIE domain off (its idle
count goes up by one) and resume works: the link trains again at Gen2 x1,
the NVMe comes back, and the first 64 MiB of the disk read back with the
same SHA-1 as before the suspend. No errors in the log.

One thing: suspend always prints

  meson-pcie f5000000.pcie: Timeout waiting for L2 entry! LTSSM: 0x14

0x14 is L1 idle; ASPM L1 is enabled on this link. So the pulse on bit 12
of PCIE_CFG0 does not take the link to L2 here, and the DWC core goes on
after the timeout. The T7 datasheet I have does not describe the
PCIE_CFG registers, so I cannot say whether bit 12 is the same on the
T7. If you want me to test something for v3, I can.

Tested-by: Lucas Tanure <tanure@linux.com> # T7, Khadas VIM4

Thanks,
Lucas

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
