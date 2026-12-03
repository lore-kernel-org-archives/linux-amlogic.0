Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EA54606A330
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 22:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KTgRBvFp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=CUkxL99O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yTdZujUTJCIRTXa5m0DwyYoB1iERhzvxaUYAsjTwvNY=; b=KTgRBvFp2oOuYmoVVmMBhfg+75
	fFcMx/Be84lV/A+hZE+qe0Gvx2u9VIWSQS1PKQ4DKSu5RwNUstQfcxIUZJI8bB2SvuxdNrYc5PtRd
	MPKIo5dURFEavWLNB9HC63FYuTBEAnttVmwpUHI65AxEfHU3k8YRnaeaz997um3ey6y96Cg4irEei
	x1r/x9xC7Ri9pIWDDiIGAM9/hKAjmrQZAhMYvKcQ9cFsqciDa5d5ET9y+72hYyUbqMnzPEWP6Rp/u
	t8KpwkEsQAfgFFc99bnLWstYqSReFL/J7WVX8qFOU0D6wJjMnSK7oNwO3NvXr1F0HPlYBdX+qe87s
	2HEtyt7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsx-0000000G4sO-0Ydr;
	Thu, 03 Dec 2026 22:02:39 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsq-0000000G4pg-32PV
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 22:02:38 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso1694335e9.2
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 14:02:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335351; x=1796940151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=;
        b=CUkxL99OYNs3JIVRhk2pMb7H6DlfzoPrJ6dB5AycYyiAI3HbF+WTbOMtVM4scgmHme
         xX8tCdnxy+VxJ6WvuAkuCgX2BVTrLJXN9bCeORt/lJkdJbPfmjkK4Rsvjn6t/5iQNydr
         Q9Kqs4ENoYWim4UmRapMXPIzkbRc1Bpb27JqKzBIFpT6VxB11KeYGoUdvaWUuWoAYwiG
         o8ihdzjpyrd54WgWjbJVhhLgw2KfdOFVRSmypJPnlzRtRTCfx6zQTyUr0qUdlUNhR8Rq
         qitBCgsNRaSz9Nduvkcf8ssinCn9M9rEpNUyt/yG/EeLYjKA5/AsHBj9llpq3SIybGxc
         JYyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335351; x=1796940151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bAwG2BO0N+fsN8x8oGu/EzxdBt+IXxSGpLc2GzhEoq8=;
        b=0L0mMjwKFEk/ZZ/UatZk5QdceqTikfPAPaLZm/a1Hf0nNAKvxQprDgCpBYuVWX2OzQ
         icaNnSMEb85NivLlbuyNoSPvEbfmL2tn5nlVo6YzxrYNGDvjZG7Nxq6IHt88Tr455SBn
         ICdJeQKc98o4kL48dkEe6mTqXoPi3euKWtcoCIUB/HwZA6y5aMMNS1uKzL2JpZecobxN
         Cxs1IfPyAdy9ugEy4/lNVsDaySSBL4w4RzJjhWLTDHTYwtBx38m2MyjDEto25SoI3oS6
         Vtz4Ut2xDMCa69W3shGP7eRFx4UpJ8ildI0v3n3iM3hPVpRYpR/gvA2kVwAb1dx3WNsS
         XW8w==
X-Forwarded-Encrypted: i=1; AL+hErGpC0nh6eW6khBiC6kxKAL1YnEJ2ycUFdHunBGVgek5e9Digy4bqyPEqRYT76mVYGlpNIv0paPyidwYcGPy@lists.infradead.org
X-Gm-Message-State: APuU4Z9ACdZtrXgKifocPjAQSr/BD2A5QC8hYJRqKqjWpdGb6uheiuWz
	bnS6XfZS46l3D9EuocaZqRYfjSLnfNTLJDrI/NVArwtL84DYwxmJwKdUYBsnc0Msao1wzoxDuEQ
	WCK1Un5M=
X-Gm-Gg: AZFdTZe3yxHAVCFcbDeyDVsuj4cK2aSf2zcTGGZhonQV21qHXQKlYALtNtaUwpDAtoi
	bXGH3f5jHC76goQ+bTvVdP/qCVYPhgrwdN6hyoWQAXhUNkJY20rvv+CR8Qn/58sd4LKfqKzf228
	Y2CDFYrOdvDrlJqtO1UmiuCfm50aqu2S5bRYdp4V6to7+Qfg6s7EVUYjRNl5ANXX/6tzQOKZw7U
	4UVHEKfhGg9pz/uQ1KO1xdrKz0HXsAuttetydPS7vzom6fWS2vFOjZ0Wi0bFizHFFLI9iZr18NO
	j0ziPet2MOCcusr6KjFXnsN69I8NeglBBDyFamgJcS2SoOQ+SGIvYTe0WCKVXGLuwgM1SoM8WnM
	W2oEIkoX038pL3AmspKweM+qnlDU8GSpMMDFGA5uwR9ubTqQWF4kAwZN4KzyFyWAUyH1xfNOYfQ
	20kE4rp0qspOAVl5ryblaFyEYe6Ws86tlIbNn5FflM/gAcCyvaIFfhur9/CPdOhweMZy0/6VIzM
	s+xAT9c2uurGGz7iuAgF3y4QZbxMU4zyBkE9GWqSnbZPJqstdBRZsAXodGyzHOk0lrEa3cvpTFc
	6eouLlbWmnaTSeNhT5Ws+Vj3llfY1TNyabTu7A==
X-Received: by 2002:a05:600c:620f:b0:4bb:e92c:b10d with SMTP id 5b1f17b1804b1-4bbeb6ec2f5mr345195e9.2.1796335351171;
        Thu, 03 Dec 2026 14:02:31 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:30 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 22:02:25 +0000
Subject: [PATCH 1/2] arm64: dts: amlogic: meson-sm1: Fix the NPU interrupt
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-vim3l-npu-dts-v1-1-66070d7ff83e@baylibre.com>
References: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-dts-v1-0-66070d7ff83e@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, Daniel Drake <ddrake@baylibre.com>
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_140234_319865_9A38C056 
X-CRM114-Status: UNSURE (   8.56  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On SM1 the NPU interrupt is SPI 186, as confirmed in the Khadas VIM3L
vendor device tree (mesonsm1.dtsi in khadas-vims-5.15.y).

Override the interrupts property accordingly. This fixes interrupts on
the SM1 NPU and allows NPU jobs to run to completion on Khadas VIM3L.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
index 8f5b850b1774..dae336d5f820 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1.dtsi
@@ -587,5 +587,6 @@ &usb {
 };
 
 &npu {
+	interrupts = <GIC_SPI 186 IRQ_TYPE_LEVEL_HIGH>;
 	power-domains = <&pwrc PWRC_SM1_NNA_ID>;
 };

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
