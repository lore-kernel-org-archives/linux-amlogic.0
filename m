Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA09860A261E
	for <linux-amlogic@archiver.kernel.org>; Thu,  3 Dec 2026 15:31:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3lGdACo6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Dkh7jTNm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=lkw8FrrygA7oB85pgexn/37KU9JRYU9ALKqrjalyP9Y=; b=3lGdACo6i9MzESQRKlGMmaFUaG
	Zu4KKKbg+HWRkQuRrKrIoGyMZGeCuMxzM+oVH2GmB4eczzGuJcydKhep4Yv94MA+z7qqZUAElcvJ9
	EMTIvjM0TQSTTDzc2tOJ6VId/7qyL5591U30ux9hFfCt8HUDMGX6qeNV8BBDLSLwt3QPkpc3bFU97
	ai0FtvkJhW1FAMWGgjz1gDagICUttWf/UuFdTVhDmbUt/zW219rTJux8S2u5FMf27Kd1YrTwiKMh5
	sVioeZYTa42ri4ettowhne2rloXsT9XdY0wfOO0MNpbWEfBKRHYynvsm7XhuveFZXneYjYAor3A9g
	aUUUOrKQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8mG-0000000F8fJ-1WM3;
	Thu, 03 Dec 2026 15:31:20 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ8m7-0000000F8X8-3Zfr
	for linux-amlogic@lists.infradead.org;
	Thu, 03 Dec 2026 15:31:14 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-490d59c3edaso772752f8f.1
        for <linux-amlogic@lists.infradead.org>; Thu, 03 Dec 2026 07:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311870; x=1796916670; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=Dkh7jTNmSqejYCeFtF2y5TfjDaRALw4N5LL5S/SJWIjLkUx4IXUp7GsFjFJMzN2nx9
         Y5JG2LkCGYLmGp5bNCAQQv/3yxroxB5qwkyeeTzdeHBkZ1/BILe1uvcvibX+dMtd0WKG
         Qv6hQLbGkUWG6z0Pbf532IyscruZsktuN3+EGsZM2QBDZKEEk/h/dyRXUWKK6jPtS5tW
         E2dxIHTB+ffsDJYEoOD40DqF2WGFdL75+ME6P1hYQXk8YBnT2VAo0kjx8/sOqdlq0+k0
         /K82ZHWGR9CZvH2SNrrrPAMALuogkBsSEqj6Y6BeXIGcvHruRDR2jL3ozEHdDUqDUKyx
         jXkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311870; x=1796916670;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=lkecgvUkjV+w/VM27BWSeXBBtLncbaga+UvkeN5oHqEUgAd5dVNRIIqULecCD66mBu
         KebaTwrCgupBhJskbqn8pK5N4z9rA7DnjmfiDZQooxjxSE1J/PfgAz9fwCGCdYuom8S5
         YbdP5Z89M3dmmeVszUo4/cRkyBfyeOWrUE3QZwvwduCy6BS1hnt96ACGfomLNz3EvQhg
         5ySkIvpO5/VlhrpOXExIQH66jxNM+jQatMI0edJd3ZOzSVpcF9Ouvl3hRxnydom5sT0R
         p9jYXg5ReJtnYdgUUvdSIWE39kJPXjKVKHVGBISofseccsoNTMDEYw63gsMP0sfIZjPv
         L2rQ==
X-Forwarded-Encrypted: i=1; AL+hErH8CZlVv0GMrHz6QL75FU/WxAkSM3oEZCZYdXohmeLM6OfVgiHwKb7qfRcdcaz/l12IcoWaxLlKDJVVrD2J@lists.infradead.org
X-Gm-Message-State: APuU4Z/E/oMPrEc1Shc9/bRiAJA/PemN6Zmld+bPyN6FnWpQmIdg1yuL
	XvRRtFDICs0CvBG6joltmbcXerRRXR24Y0kfo+NgHlS9X5m1jyhEEPEv/4bRpCkmy78=
X-Gm-Gg: AZFdTZdAuxaUZ04gV0Us/ngkvT4xTzYxWp2WiADCA500zu8LznK3SY/wfEZEQBdbbO6
	C7XmwHd77oODVgUQlvl9x0IBTbo933iNR91fK5C4CEhh7BDR16p6wRNc6Eq5jJVjApXygPqGgxJ
	/zbAV/LrvJaUV66KO4pFtk4kvYbMZ6dKX7NlT3/EJoYj4k3DC4GjG1py+Ffb0gO86ivnGIab0Ik
	UZeSJLxpO3AlKx0vnhoy/AZeWUch9JLfUxAMPnepLs/+/XgzAHQYoW8r+LZKgzv+ePvEcCBLiFl
	Kz+jatH8DKYmYzpMrOhPz28Zl4ORqvgVnEBVF/SxcGPP3PqxV0JeHjYDlDeah0ns9o/MjUAfjoQ
	vckXXSrnH0o2ugS50v0oihSus1oT1tSIZSszcqPfgkFImqEdOKPs1C0zDCZuTM4aTq9X8VaSGI6
	yqY8IHCRXMKPfW4AETNnlmESqZ6RwlyHOSI6KBM0g7zrerDCWrVWGkVbFrtKBCrf6DZDAMYbI/5
	dSZ9TaY6usuONDxNIm5rmzw96bsFeVtGZie8OYbS7xmZLRvHKlPDDBVCNscuqh9I1r5V6O9l3+X
	ocbQ0pn52YrzNKkCWXKtOP1Wn5ckx4FDUIzKMb2SHUgK+XcSkA==
X-Received: by 2002:a05:6000:1446:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4cf4461487cmr5608940f8f.1.1796311870089;
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm97527832f8f.14.2026.12.03.07.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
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
In-Reply-To: <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.3442138496590879190.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=422; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QoltHJlAZ6oI7PsJJGXKPstQD4D6TdGAHNVz5elaNNw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VY//ER7DnekLzhXpby7YvbW5ktt02bmzS9+06xQt
 bJQQX1eRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACaytprhf1Vc47+jq/xVP+zf
 ZLHsyLQ/053Ucm+Izanesl6PMbfnx19Ghv+93/WFH1aray+K5N2R8SrBurtZbNeMeVsOuS1/nnV
 pBTsA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_073111_898384_B179475C 
X-CRM114-Status: UNSURE (   6.99  )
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

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP1 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.

Fix the description

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome


_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
