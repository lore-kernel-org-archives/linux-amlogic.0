Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8818606A31D
	for <linux-amlogic@archiver.kernel.org>; Tue, 15 Dec 2026 22:40:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bBLTZVvl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=g0NZLiBs9qq9SoBkYK5/276Gae3k+CGVR9g5K1ZPWek=; b=bBLTZVvlH0jgQPeEVjwyYGvLl4
	WSpltxyEXfBLpzLmUvRXHPA92eemHo9fQKTMBCMgmKoUidO7GLK/yfQGrPTuKEs485Os3RdfUpp12
	ax8ZMSvk3wwahXhPNAhsXo27wU5ZbTlIpcXjEictNpqAD66+MgjIx7iNJxs/yVIIeE5wlj5UtZArd
	BBIRZnKMjOkj8ecr3BgsglIBmt5AYSgKB1jwsWYKaOxDGBR/KUhQ5Q0gOofh/vriEN8QeL1EgfnCU
	4vJy2bSRmQjPzYUfUVtboRCcc+OvlYbX+GXs8WKx8xoe2RA5VtYLxSmF0oPeiQLAkctr+2nTj0Yve
	weFyf9Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCb-0000000BjXE-1OPF;
	Tue, 15 Dec 2026 22:40:57 +0000
Received: from mail-wr1-f50.google.com ([209.85.221.50])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbCP-0000000BjMJ-1MYq
	for linux-amlogic@lists.infradead.org;
	Tue, 15 Dec 2026 22:40:46 +0000
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1070905f8f.0
        for <linux-amlogic@lists.infradead.org>; Tue, 15 Dec 2026 14:40:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374444; x=1797979244;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yDtB3sUIUVDyFU4mDwXtt2gK8b5/ZhjqEXUx6mNUk8E=;
        b=zxyv6xxRpq1HhsuErN6ssxMOI00BRK+9xJ79CN9S0ks16TsHCT/94ecYjIqtLJzQss
         mScb9mTYSQ1Z+Yq3QEEuYtVb+/GAz197NgYQpFqyVFUICGkPYfFgQwrqRb2wyrRBfg9M
         pZ9jHhXEiw2UtmkV1c5wfLlnZ67eC2ajggRZEul2WZQDIbfLCMdGSfH4kZqLsx/u7NWE
         Nf2gpjQIqoAuWFHP6iV8jZsrIL+CCHBXZD/iiIqqBHF6nUIVloz8jNlOitiKGAgwZS7q
         09rmtrxRQioaqBDx5nG8423+0DbBBpUuRzlvw2tyyR89qk82QoJZnamHIr6cXw0Wxwy6
         LJDw==
X-Forwarded-Encrypted: i=1; AL+hErGZIpqoEZhcilYebgPY8j87Ir4yL+C3OWIzFgHK+gHjbS0re9pUjizhtXtml3nl9Rf3Z3nIPT52QZGDg82N@lists.infradead.org
X-Gm-Message-State: AB4q+uFriTqXBTgkqELvYmoWr1mRD7CzwP6sJ7co3qbGfV+NmhGxyev8
	5odUq7s+bz4zAkCnapa6k5rrBuz3af3shDdqNdcE8/SkafBBx7UG1jdb
X-Gm-Gg: AZFdTZdtCoariAkGaBBBaQ/x61+Vlr8CbOw0YWUEAWctGLPtsgp3euT+OPpKyAtOgMm
	H/dxgdlfB0XdRzI6ej3zi7iXCnBcJFnAQMKjfFdm1eq0DXg+rYfCsFcCxDkT9kWfy3ZbbsnvX4p
	HP3pc09SxXfHMxR8yiaDJ+XPrBqYVCUHCwLEvYBCWQd3GJAvHWy3aWp+DxTWeeAoS0XuQ7TqVX7
	SZhboEIpe/8kdowuYvQqihBO+klgVcqwPlkmWPY1AXUQHBiJf5614CdoVtv7MM9096T+lOZUUSx
	QQwPm/2E8KBcq1Ac38QCyR9JWhs6h2pST6jLRl1N8wUNC1dyvy9toLqkCVeenhKRh0l/5FKsBB8
	pJLKQ7CfRHYS5pZUzfF4hjNToLi/UKHsyP7AXxybQh25YQ/EXGAV5bgyE9GfimmhzJGvAPqkj1Y
	4nORGnHHAjLDbLd6kOwHlb2AlviFMXzyjucNRv6xqCd7o6GtgW6RsPWM1REcshl0txWHVjE+hP8
	vYYt+VkzpiWzXmC8hepXcN2dD1Ca2lhpgtmYPBXMU6NqwLKWMm28CmOdUDoJkckc+6YTLnz7w0d
	eUtqHSvSWmW7Xz4TkfsYFwOtSJ6Qo/aPefn8RQSMo6HMUS982SJDM246e3gt368wKxDWKs2pVF8
	fQ1imD8a31+WgelzQyJFMbviO
X-Received: by 2002:a5d:5947:0:b0:4a8:2fb7:e610 with SMTP id ffacd0b85a97d-4ea58d33295mr1010919f8f.2.1797374443694;
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm1397219f8f.2.2026.12.15.14.40.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:40:43 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-mmc@vger.kernel.org
Subject: [PATCH 5/5] arm64: dts: amlogic: t7: khadas-vim4: enable HS400 on the eMMC
Date: Tue, 15 Dec 2026 22:40:31 +0000
Message-ID: <20261215224031.292008-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215224031.292008-1-tanure@linux.com>
References: <20261215224031.292008-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_144045_414161_FCB0852F 
X-CRM114-Status: UNSURE (   7.99  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The eMMC is an HS400 part with its data strobe wired to the SoC, but
the node only allows HS200.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 124692c6914c..27cb34cf1262 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -462,6 +462,7 @@ &sd_emmc_c {
 	cap-mmc-highspeed;
 	mmc-ddr-1_8v;
 	mmc-hs200-1_8v;
+	mmc-hs400-1_8v;
 	max-frequency = <200000000>;
 	disable-wp;
 	non-removable;
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
