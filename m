Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0291A606A32F
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 22:02:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wIsEIc9b;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=fSeAePHC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=e/RLJbhO9x1vBlA+AwN0UTisMvZe86UL56c4/C+yfwo=; b=wIsEIc9bWKxD50f7bgCz3A2z0t
	07ugFuWbyYKf9SVMNZvB/yrGgBZaSnBDtB+1uPvsz5xAGESc1OT9mi9lpbrtxE2uF4hHvvDMEpwCd
	PdGQLh3172cg7zz9N7Rwx2kozm7YRroiibKJPRYoEAIhyOafzm5+YYN2mkyvMJ/oDkFOJ1cHh3f8p
	f6y9RuVogoiEt2Uz+jguGSe5UICuEuej/gndvsxZVbkQwbeayln01mkXa5WWfoNrMYcZ2L0Ms8pUj
	8iOrYMFlAjrsA3k3wmoSn3icrHxJZ5tl4llqIqPsTUPQcZZNB2M3pnhPpEUb42b6ci9CGou6YDAY0
	RbBTk0Cg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsw-0000000G4sI-49af;
	Thu, 03 Dec 2026 22:02:39 +0000
Received: from mail-wm1-x331.google.com ([2a00:1450:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZEsr-0000000G4pk-3iUb
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 22:02:37 +0000
Received: by mail-wm1-x331.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so2014655e9.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 14:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796335352; x=1796940152; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=;
        b=fSeAePHC/cwmkaX4CzkYs9BCPNQqcITivTQp+/50miYAf0e9Me0L7xOyDDZzUrw0OL
         O6fCiTh4tcuFCvNtMex4XQl/fvQDsO4wXf2fOrKcP7stzDokhCPhahHbLQE8QDO+s7xz
         nb0tvXjZ/ZWOZqb1DmuVwyftV2251wOrs3L9vLpibH5W/lCG9hhWa+calRy/GGdeVeEm
         i3iFV5BLc2H7t9gIaNxjBvcQbPvpzH9aPiuP0SSjrnQBsRhC2oRv2mcrGW2icsIr0eJB
         aazLZaqQ0XQB7vCSMCxQxrR+SFfOjuvO2GsVjKvlNl58UfV+AQTRMM6DOvOu8QNDv3gx
         dFeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796335352; x=1796940152;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vAG/RkFMp1W/xsQgTBOp9obcmns+Kigmfd3WnXp458A=;
        b=L0R826u8SwJGMoa1UI4nW3eWSJvHJLrZKlfv0TrlQp8PaSA6Ku4FfmnGVFRJxgEyCj
         JpLfrRNa3rkquCAo2gd4eI9puaYoTmoguqUnJT2qLPPAon1HJk3wUedXPpbHrawYBsJZ
         5PHtZYw1hFwipSHfbJ5N6fM1mnEYyR+h6k5j1iPFWv9tEiEm57C8LTlWompOh3sM+WPY
         jHxjd1fgv/R0hYkIcfy9WqvaXYVtPdxR/msOat6438N7YNck7+sB/b0XK64qe/rlc+EQ
         Vbwv+idYw7pQIACVhKm8uO3m8voyaU//cugctRd7Hrg1tfxt8YIr1LKXwm1n1Ktwp6wD
         8BAw==
X-Forwarded-Encrypted: i=1; AL+hErGJmkra/pA3dU9v9zZyQn6sjIQ3PC3jKHoER7eVD8jj5TIQ8zJDEVb3yVMJQSahhTU9dBIIuG2axXZ73eiA@lists.infradead.org
X-Gm-Message-State: APuU4Z8i70uDRq7MCnzHiYAMeVxNATv68Aw6O67ixtQb/qWsV4WtJ6jg
	VZOuZOONkjq9oeOSb8StHXfUxhuTOwu/Rp4et5aZAXE0mvfoZKdd26An1pQKLj/k7qIEXQiMNK2
	XvoftgXs=
X-Gm-Gg: AZFdTZd9J0+Z1T5+bJX9eBoA+0iSi82pS6dRznHeF6XxPTLmFqT2FcZegCHOP9hmoUj
	C9P3FHFPS5fKkFqrl2eUoJLBKrCW5qct2jOAaMA0QUrDvOSRn6b4fzE2hMQHBi1SWvf238oyoFQ
	yd7tdqITp7tb9sEJMd2S5OuLYbhxp7t2NRVtRq1YiZrVVendub2EdFexsiuzL08ZqTueyebhky/
	mup17+QaZIKqFNktMvGRLd0IdPvBnIFL7JqQmm64cVWWb82q/mbXCipiREdKe4nZek+7Xo7GEXT
	2ePMruS/1fRFO4NgCJO6aTO+1MHx68aLgNmLHp9deVotBxDsz+dUwIVGaB5gooW15DJI8uFriC8
	R/oDIwrzAQT5y14LKBF1oCMIEEityfitfYTDaFyWG0UPMLB/T8ZlybvZx0tzRiI+hFBUbZM+k9U
	Sx3Ih+hP7BZSn7GbfhsBXL/CopwRAIw8gMGX+awyliz7TUKlDoYvVlL/q3BUR1EAz1kblV11GSf
	021VyhND66hN7Xm7xgRjzaGVYeSooo2mCfmHLnXfCkKMt1l974+OUtjg5YFuJCBJ3/MbfduWUK1
	uia6/AlqtkoJnGPZwohoFnlT4bqtMRH57McQ5w==
X-Received: by 2002:a05:600c:4e93:b0:4bb:818d:8d8f with SMTP id 5b1f17b1804b1-4bbeb8c4879mr62355e9.23.1796335352425;
        Thu, 03 Dec 2026 14:02:32 -0800 (PST)
Received: from [192.168.1.123] ([2001:8a0:d6cd:9000:86f4:4e71:9fc8:3183])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea0b7f47sm5394975e9.0.2026.12.03.14.02.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 14:02:32 -0800 (PST)
From: Daniel Drake <ddrake@baylibre.com>
Date: Thu, 03 Dec 2026 22:02:26 +0000
Subject: [PATCH 2/2] arm64: dts: amlogic: meson-sm1-khadas-vim3l: Enable
 NPU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-vim3l-npu-dts-v1-2-66070d7ff83e@baylibre.com>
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
X-CRM114-CacheID: sfid-20261203_140234_300880_81BA7BDE 
X-CRM114-Status: UNSURE (   8.21  )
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

Enable the VIPPico v3 NPU of the S905D3 on the Khadas VIM3L.

Signed-off-by: Daniel Drake <ddrake@baylibre.com>
---
 arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
index 4e1e9a502666..fbf5136c5631 100644
--- a/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
+++ b/arch/arm64/boot/dts/amlogic/meson-sm1-khadas-vim3l.dts
@@ -97,3 +97,7 @@ &usb {
 &sd_emmc_a {
 	sd-uhs-sdr50;
 };
+
+&npu {
+	status = "okay";
+};

-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
