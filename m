Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11B41606A68B
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EnocGNVr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Eo4Zgp4m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=FKb3DrEuh0H1q9SEH4vurDm7jOEPVVv617dirT9S7fU=; b=EnocGNVrpmFXYCRu/6WhGp/XZk
	XSEosGUvx2S/pLfhmICU4UXNI0NutUF7JLHrFim170oKwC/vISaknEY42/8V699YthzT6TclANJ8F
	eq/emgg/c7nTFDJA4bNDKH5Ff35f0dINc5rIYtS24WMRC0nGY3uuRgqHwG/nPO/h1DTo/WLrYXMml
	A8mUyQWnZ2voGjUgabow6RjVz4E4u2gvcD4mXf1/v9sybUlWA7giEO4tJ2wu8cJjyDU/msPaMcG8N
	XN3Wkf0jB4fuS6p/BrfGm+CzjFDiCCz5NQP5g3BYyeZ27dwyGKKES58eQtvC6L6UTyvqT9gEspKQO
	a3KXAjUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mG-0000000F8fc-2qB6;
	Thu, 03 Dec 2026 15:31:20 +0000
Received: from mail-wm1-x329.google.com ([2a00:1450:4864:20::329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8m9-0000000F8YC-1gUA
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:14 +0000
Received: by mail-wm1-x329.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso77676785e9.0
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:31:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311872; x=1796916672; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=Eo4Zgp4mnUc2h2BT2rhoLixfu/c1uoKry/v9tXx+VVx8CsrZ/Fo48+4pWZj5+tZVn3
         LmYTIlJvXQXcwTVXuBc1pn9NWMozXCAgmMxSSJKOuX+wl3pXBeivVp920pVAfANRHhUx
         XbPG4n9fCRAcwGMKnt4g4MsqIYaf9ESQQN5tCjzAqXOAUm6c5V0NZwKQ3aBGPttd66ta
         mO8kUaG1x/5pH/gSHxVrBInIeDxvJYGmI+NCk3jd4YJQbs/ep4Pclx5WEwcjlRkV0L7R
         28Auf9zfOkFXDg5++7PXjUfaLZlFYxl0tKGlyaEpbr9nSYFW8YhF2hBooG0pEm60YSfW
         S+sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311872; x=1796916672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YRuvXvR0okq8sY3aaJY18ibyR7O2B9NyMVOIQSWYRj8=;
        b=WNYIonIAU7NXIs2lBzZ3F56ckIq8LSbtsDXLsZ5+CG8Kxofx5IodfBOM38y5jYfRqu
         e6UKS4+iSE0Eoh1OX5vbvExtcadDlTgbbjDvnUFLlGrOc3NozyUMKD9loU3NwASuww0W
         hdvZQYk2CZCTC95uNudNnzBtT+SExFNOlK0PmZW1nxrDm+i/C2Ie/0bgQkXffi0xRmm/
         Xl7DNOr/5XvzUuN4wO9dKgXlJE+1c6sc0t9nE7dQYHTiIfGjI8/WRPHlhBiibTc5pR8/
         GlTHdqU6Uu1EYyDEGJXk0im+iKcKEVeHgaHwI0CTn5+blW32/Tgjbf9sr1eRZ8BXGSiu
         IXWg==
X-Forwarded-Encrypted: i=1; AL+hErFbmApBv7BfCIPhOY37uVzuQvYVxfS5FMQSgwdgtOdflCv4nBSiw2tmJ9XaJVOyabyzqWx9xG4Ue+tC7pv8@lists.infradead.org
X-Gm-Message-State: APuU4Z/LKCXMzZazmgnUoLgaOIVS2PsOMMLQ/wEgEiOuhaXLe2JVMDdC
	sOYrEKtZEQujD8OuY53nIgJAz3exSpoeR6wyQsDJsmgy8IlVNze2HY71FdpBtN11/Po=
X-Gm-Gg: AZFdTZe2HVk4FXeLLFsb0N0EMXF7BNpEo2e6t6lvWJlfcSzXNqGMAf08l330tmP0hNs
	9aijgFNaUKYXqv29MIJ8uY+VuAeoqMP4V8KRnef292o9qQEDaQEDljWCS4AlLyMzjrZDYEmZLqo
	na6exUWTwq33OpR/xZ4pSzDKrP7KnriBWcEcGAAiE0DWzcwudoG96tBeC9pj95ynxF9YGPS77o3
	qrqoMqvewDUBUs56ILx4A1W3zkYZpvAdsPMOIwgybx0alSoKkEk9AWyKDqxcbULANhD+SfNA//W
	fIcRETr5b/2oqIrrRgXvp0kRnIw4j0KinD8AUX8g+p7WZ13poCGVAjQ4Xhvsnu3/Skitsi+SYml
	qg6QE6V5a/J3Gk0ODRsrt/+l4AaEUNC3aBuForBXbLXQ46wG3YlRC5yF8NyEW0fotNNfX0tQh5Y
	gXuCsIZRFNxdJ7Em6VRrA3MUZkdZW9q3NwZ+a52JW59Sw2s++X1ksdnlpuHrTuYp955EQD+2RAE
	lGJk1tVDYVek0YFso2X1KllU68PxDjwo0Jrq9G7tvZYFhw+CPyuWuRGyQgwFMmVXtsguRy+HrnT
	8k5Ficfuy2XkADAXmRf7SkjMTusushtTk2XCGNt1/q5rfDuJ
X-Received: by 2002:a05:600c:3555:b0:4a1:f377:5c68 with SMTP id 5b1f17b1804b1-4bb8881da76mr868273675e9.34.1796311871517;
        Thu, 03 Dec 2026 07:31:11 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb906640a2sm745762755e9.0.2026.12.03.07.31.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 05/13] clk: meson: a1: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-5-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.11732721321555681254.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=361; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=M3qHT/ipBE3Ok6avOj031aSo5KfzY8JvUgmaRJP8g+k=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VayvEF/FI5NiA7ojlsQrmZpEbWnO19g/o3uz9NeF
 E0tvJzQUcrCIMbFICumyFLDXS3+TlLry6zpOrdh5rAygQxh4OIUgImUtDAyrI3V5BGXUZnzw63+
 5KwPzGVp9fbGL1ZuWvzawuhUjqtNA8Mfrkdzrfb8bbt7RuLm1Nc/3aWMrh96UrVuM6939N0ioSe
 CDAA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073113_479007_A68DDEE3 
X-CRM114-Status: UNSURE (   6.39  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 01 Dec 2026 16:56:18 +0800, Jian Hu <jian.hu@amlogic.com> wrote:
> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
