Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 950E1606A31A
	for <linux-amlogic@archiver.kernel.org>; Tue, 22 Dec 2026 11:03:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GM1n3p2Z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=O+/jvK7M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:In-Reply-To:
	Cc:To:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GP4igpGHZkiqOVU1wK6q9v1/+bHTQYuCQeBn+SE3H84=; b=GM1n3p2ZYrNv6yTzvsljQOgnEB
	fC8xGjR6WKCxFean/vXHLeMx4WxhidAQtCs+0VC34jcDRO6ZmKYlFyTHWizeWKlS1Si2aeEIydUel
	G3L2GmwL1r4qiyFq8MBaFfuyedwuSg6sA7Qa5/5F9U/eBfVMoijSWje+ODKOAOEVfb1cZmTSqvXTl
	oxuHb1gZCdr6Jy/TU4Xl0XcEiHwzENNbxB0fqEvFxJ2Z2WSYfYcsiWZDoNQYCqsnyzKhhql4Iw1Tu
	ep4DSZ2JCVgCa/gFudXIdX/UJRPz4F+4h/aLJKVVKePonTSX5gasOaGIqtDUi3NflJf/XHi5z+d4H
	a7Yzl3fQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxeG-0000000AT3m-4BHo;
	Tue, 22 Dec 2026 11:03:16 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxeE-0000000AT3A-1bN0
	for linux-amlogic@lists.infradead.org;
	Tue, 22 Dec 2026 11:03:16 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so6159125e9.1
        for <linux-amlogic@lists.infradead.org>; Tue, 22 Dec 2026 03:03:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797937392; x=1798542192; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=;
        b=O+/jvK7M/o/UejDEj2HdvZOiBkw/UX95ilCcI3gRLqyaVfc5DU79BTmg1DbGqccy8O
         1ugaa2s/uDUbJoSh4XH3ftPWSJ3v8yYk61JX3ubKf8ijsZLtbJWkFwk24qXuHssWAjtc
         +F/D11pyPJlSYOF4Q28i9NzkvNATD2HGfAZ5mvurO6M69w5LrAnzodvhM2k/Ilm3lXyA
         BHHq3W6myFAIc1hu29OwVqcAqgmx+2yjcKnIsAVZx90H5UQK8/g53Ul3ETMACns06+GM
         9StE9VAHBAopD264hS9hKLffmj/cVO26X5DRpD/iwTQIvjOm5aC3HoKs4Wv6FJDy+zVA
         4hBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937392; x=1798542192;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QUPjILivMUnKdPX/vmOdIG95Mb1k/U+agjqtkyw1pvA=;
        b=jtdEpghniWAk9FpRU5sq7E4q8YAA9hlZeqS8GjNMBT6QCcbldeJQzH8w3o4cqeFuSl
         Gruymo1Rit7i+75EVD1aiqB8vqOVe1TV18XNikr0xtgU5kURmw+wWHbvL/IwZ3QbpzWd
         ha1vsCN6X99QI6SZeMdUrdB0YT8nbBBTptCHLNwAeefo+TPl+d/scLPiEsu6Yu3y/jOj
         k6T+K5ywlXRiId1jayJm1DQqXvUflETDvTWyV9HZFNcNqCLH19Np4/1loRbHgyFhqeV9
         H7L886tR9wJQZsi0B/ViSqdlttA/FGddhXJPDBjALBYjcnC6tLLXIpMOTpGWQuUwgEoh
         RQmA==
X-Forwarded-Encrypted: i=1; AL+hErEvp0S+UEYiJKAauN78ysy1cC4vTpBFqWMmHE7conEqYRk9NiTvfpwLfa7kOp5LPTYBfjiZoewy0EXN+7j/@lists.infradead.org
X-Gm-Message-State: AB4q+uGJY1Dmr3H2b6j2oA57MatZgnezlcqAnn4dSGxctUR4n+IpNFVT
	tzvCb2vvHAYMT6fOi/emAZYxOgfEpAk5BlABkDmYTtX4AqpVaX57f9vgo3asGoXhUQo=
X-Gm-Gg: AZFdTZdnNQAEk5F21DLbhnKBtVk/v7KzY2O9dfLFZcP8k5vVqAeYa2EvCrkYpQqRFug
	7BihhFdW/4awOnit1a/DiSl76f3XENgW/lGhc7sTIM9Rz99kIzdmZiXD1PfXezDZ/LLpOxR4hvt
	pKQc3w794DmVD/AS3GSNtZlJYyTW71TDtajyuUBLe6JCx79WdOxdVR+sMsiopONb5nNktHVRQE7
	5gMfe3RVsb15ceqKeb3kpd1vefKvgA7x5RUlQttOHCvJh8LtQ0cnf7yoUXwCVPJugLApbkPwcS4
	X/pj0X87Y88HjF83oCdD3+/LvwGJ0p7b3jc+fY/ixycSBSCsSE5OD5b/twbrTBedZvK2QaUfPl+
	vt3qwixtiIxpVqkQ9LvEaeY3HjYz5s75iz9ui2ijXkRg3yeSzStAaD5OLjUOrQ1QTkgvsMzzitd
	apPylq12LVBO0FBaqjscT14pfqJ75/sRqJdPBtYW4ES8q+XCR2BZWgmY0r6lbxYrpNjNrzGqmQ1
	gu+IsE+0baLej1YvGZ7rebLBln1Sc+6sxFtO00OPfxFUeZoUoM7kztzXES0ZGvfECXQRTCIjMmW
	OcclMGDiZoLaRsB+rQgx4SeuKJqVXnVQF5uCSWy/evyYxyk=
X-Received: by 2002:a05:600c:1989:b0:4bd:b2e4:98a1 with SMTP id 5b1f17b1804b1-4bdcf8aae73mr27633735e9.14.1797937389364;
        Tue, 22 Dec 2026 03:03:09 -0800 (PST)
Received: from [127.0.1.1] ([151.42.79.162])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm217394625e9.4.2026.12.22.03.03.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:03:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH] rtc: meson-vrtc: arm the wake-up alarm at power-off
From: Valerio Setti <vsetti@baylibre.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org
In-Reply-To: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
References: <20261217-amlogic-shutdown-rtc-v1-1-da21eb89012b@baylibre.com>
Date: Tue, 22 Dec 2026 12:02:57 +0100
Message-Id: <179793737771.1530479.1791821394081983382.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=635; i=vsetti@baylibre.com;
 h=from:subject:message-id; bh=HLkcaL8fl6EF1GX1mh+HVIhM+w3CChipYRyz4nYpvAM=;
 b=kA0DAAoW3kuTbdE6AQAByyZiAGsqWOmjkEgSUjlKn1PKzB2mWcXX/ijwKyep+85+/98Itt6wR
 Yh1BAAWCgAdFiEEBJfe+3B1JuEzYMlw3kuTbdE6AQAFAmsqWOkACgkQ3kuTbdE6AQAE8gEAzfIB
 bqf52ItnMixjzHfFviK4XvzzzvCZn3pZY6CwaxMBAJqYkmVoiHyslydON3tZo3dfSzrTkrjUpQE
 zhQZxjKQG
X-Developer-Key: i=vsetti@baylibre.com; a=openpgp;
 fpr=0497DEFB707526E13360C970DE4B936DD13A0100
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_030314_889597_9C2718F8 
X-CRM114-Status: UNSURE (   9.46  )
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The firmware of Amlogic's system control processor wakes the system the
> number of seconds in AO_DEBUG_REG2 after it goes down. The driver writes
> it at suspend only, so an alarm set before a power-off, such as with
> "rtcwake -m off", never powers the system back on.
> 
> Arm the alarm in the shutdown callback as well, at power-off only: on
> reboot, the register would keep an alarm for the next power-off.
> 
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
>

Tested on an OdroidC2 (GXBB) board and it works fine.

Tested-by: Valerio Setti <vsetti@baylibre.com>

-- 
Valerio Setti <vsetti@baylibre.com>

_______________________________________________
linux-amlogic mailing list
linux-amlogic@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/linux-amlogic
