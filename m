Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F76606A33F
	for <linux-amlogic@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cy65pguP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Uaf2MYqkoFIZVp2fB8IOxuYUjf2L8WAhp6hxYCB5gjY=; b=cy65pguPxPpVwrar56EgWZX2Xr
	MXu7glJMVXxLYfp0v75w6tZOVy5VLhyIxUjJWwnYRfy/j5ZzuKHIJJcNVtL4ydIVno4/3y0N7nEKL
	Dc9/RL6UOibBYQ+CZm3kZNLKAy5GaQbjjKbdK9ommIaUsuaIu77xJUJ9T/PhogiHMy+J+YUVSdUuL
	5sFihDNIwcSh1HGvCWpYWOVZgplVQsVJ3H3ma03dq66q4g/OKAgbKIcF8Ktv9YZ5ps8FYAb4Tzkmy
	GMcYrpNj3KKouqNTQZn4W563CSFU6IGlItqO+5RbQCytLuuyj3g0ww5FaiLPcxizCMap7Hy74ragi
	Vf/C7VcQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRw-00000004W1D-0Pui;
	Sun, 13 Dec 2026 10:05:00 +0000
Received: from mail-wm1-f54.google.com ([209.85.128.54])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRW-00000004VHF-38fz
	for linux-amlogic@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:35 +0000
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16444665e9.2
        for <linux-amlogic@lists.infradead.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=Shcfa/vkAKCk9wIeixb9UYxY5MnqIeCNIhXEr12ikJLyWzgyyl49n7ViofBxMLdxQ4
         ZVFVmxRrTrgl4wsJlFVWY838kk4HUx7bmkY64DSQG46C3jwcotNlzHB5T1orxarwXtTv
         xPWy1XDAS3HHOZFpX2X73T9JzifCrn1E/O04fxrzX0VmfygTxc4jx+YGhaS9l+fXbddu
         45eqCnw4tNBm514sZkQ/4M4mRT9vcLz0n28c203PTg6ewXxk9CmRwaqIPSU8GPHvwfAv
         NuXHX1wPCThlZ+Q73AvksQ8Jk7AI/6L5RifcvlUuBx5kfqbDnE+agrk0FN4TwxI1rRwi
         jNZQ==
X-Forwarded-Encrypted: i=1; AL+hErGw8F5DULTWXfWmkOR38EgpBlAOUtnmIhwJRv2vPcj82FQ2cLVOXpO9SCb9vVluqQeMQVw9Y6LaI54TRKeC@lists.infradead.org
X-Gm-Message-State: APuU4Z8mGGjdc0DTXtCcXfX9bBnePwxKEH4WbEvZBX38mYHOFkWvMXnS
	0uhTWxAEKXnYw3X+DAPgXRCj0BX3BUVAFvjfYrQCwAMU1O4PZZRO98j7
X-Gm-Gg: AZFdTZcHaXWxh0ekUNc8k8d6TFCiXL/n+20sacDVlnLEJIMrikj1/SP3XKPNE5TioNh
	AUkIU9l7bXfVHZAQ1Huju+5L06YdlMrV0RN1cD0iPN952EVyuEy4aijV4JJx8XzeDwrnIbnKAuz
	u33Oa0HyuJiLqJcXGc/fX3DA/blN5vy8/xk2b0fTt43hCxk5TjQHz15kD2Ww9onO+ZMAXGCtG52
	6SstdUnP3NQgRLlaBN4OeVqfKCFSbDS6nEvBdMvW6sVPmqWrN0jmpQhTJYl7UfSk2BFsiDVMMkV
	soXJ0b5XQvV35/0CZuyOm3wfaU7UjxngfuBelLMoDGID4npKJ5V8PUS6taVikCUgu/zDoSpUmyD
	oI9qmhY1d1ImBM5rlVmOS4YQLc2qrh1B1Hw83VgvfbMY366z7+6E0K8btYNyixtd/+5sj2Q0Txn
	NPSX8IooDQbWosWMdR6nkf/AD3vmRgCFDqhzOlsh7GV1hRl8SET0qHyYzKg5o0iBIyzLvRieiQL
	23BDjgjpc6viZjrIZelKTMSyK42/rRJ1kecer7X/mcvjA/gbwLd6+tHRX+nohCqPWWLgi+EACps
	7fE6QYv9TGeNow5yBvOs4zH53y/z7t7RYh8KwXeBEJ5t46xhUT8r27x2F9R+85DNhD9pb8fZR8E
	2CfagDHpS8I7pZkSsC4SR01gTlVqJJbZupY4gAM7TVqEqEw==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020434_879969_4A06A992 
X-CRM114-Status: UNSURE (   9.39  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
