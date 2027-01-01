Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A3A7606A683
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 15:03:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KEDMAN+F;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ip4Vscif
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=v/HovePrDBqmVrV66TmEW694eNBG/CpcUdEoI6mz4L4=; b=KEDMAN+Fmt+y4SY2zgifCiCxnT
	m+ZAafvonLbr3tOLZAQ1ceuEYPiEV/aRNNk4xFhfAMSfyw+8PRQH3GuQJl+44/6cz4yeZirW5PRJn
	2jTMlnfWxnXT78Nmkl+nf24jZZ9tOJ5DbQHH2MJ/whXgZ8k4AL70/ggOt/pFjR7bxU/K5rR7PxPm9
	JjAQPqLaL1AeUqYRk+0nolT4SNz6Y1Zc4Z6FU1ucGqI4qMNZ6vjAcqa1WVgh5K4fzIzT/Pld7mqLl
	4UG1lGrmQuf8lnePh6gbM2at6rsuoUDn3HM44NryDPpOsjVcPWxKOShVRPThTAVxWnenJoXiU2qlr
	xDx7TS5Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeAc-00000001aDw-1EiK;
	Fri, 01 Jan 2027 15:03:54 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjeAZ-00000001aDF-32CX
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 15:03:53 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bf4602d727so15341555e9.0
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 07:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798815830; x=1799420630; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=ip4VscifcRbUPgpEOeo+BZuMLwHFWiT7CDNlLwH6mK9keHJmc+IMbPvd3nVlCnoyWR
         fd6DyGrmNJlsM1tr0WH8Aoet5KwmP8jvfUhnm09dMyWsisWqJKheLPiN8yfgKCC6xGgM
         Cnh1KYevanPxIDsaV8Y91ouSRZFmJj6fVulJZIFj0f2pF0WVoDAcqbjaItTktyPQz+iH
         7WplIf4kbDd77JDDZGYe0F2y6M+YzGSmQ4ExrTeih2BwIe09NocgdPetkMMmNfraZvye
         MOfotbh4XBFg64HVNa2HEP8Ix0Sa7Cspbhr9/lIR8fTIelBwsR5seJ4z184JUn/EdAW6
         EUpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798815830; x=1799420630;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=impyicma80nr5iCW1F2V01jSlS5N+59B8LWFc9AXq0o=;
        b=j32DhH4I+NOid7VpMneYi4Wm7E6Wc5W89ak7OH4KAGL+gcHaOFFnU3mGKze+kgB9fs
         +nIZN9THXNeUDHRUtVdGNbjXWTHrhQ/B/1F63NcIXGpKqP6zSv6u+HyV3G8I8l6MnpeL
         vQKfUK0cToRme1mqzSsuuHmCekfgtFQ4ZhConqOefC0IuZ3qvR9LdrvtlOnR/0NcSIM3
         Uwn18F+WdLrpu5rwJoy2d0dzSXp0UqgTudXDmjy9uuh+Akks1B8pAGZDjshyc0lHUwLh
         4rkcNSsO2VS7+EGNaG/Jd1bxuQizYsMZOOE6H/XEGo6fQ0yabgZ0gDVn2tvcx/EFmarG
         xAkw==
X-Forwarded-Encrypted: i=1; AL+hErEAVdSTiadYSpfvBauHyCVYwcxEW1JDrEE9DWc3D+DYyLuhNqGDaDBI7K+UcdzeTJ9LE0u1CasmB6bSrE7U@lists.infradead.org
X-Gm-Message-State: AB4q+uHoEpOhxixb1C4+pBofLspb1MeSCni9RKN7iP7Ql9ZG0VGtoB6z
	eRBAiD5n2lCoJOI3UkpphumlmXPfuQFbXo2dZ+1g44YZLTVXdfZrAf4o
X-Gm-Gg: AZFdTZewsGDT97ZmnyevgzD7tmVG2cMUMI6IsE7ryxNpSjuUnOOCeSwXKjCNH0YRerL
	PKzM1s5aAp+IiV10SakuLb1UeJ67PkyFs74G/WitO2H5e7fKBJJFCmVrKHypjDq7hywX0vPnZXA
	GvzT06738m/k7XT+ZFyKu6jldu9noSjYTar5xQQbRe4R3n2Ar3Y++BsMpK2YfrDnXHyIXvbcozX
	KsO7YTV6mcCCMZ77gov1t2GAq6vZ0qZc/cwejtb7fzFODJY9n5SQGaRzVbW2vpBlgSyX5plvrdl
	meCPAznbPSkeY38qMj34bmdcsy3Gkv9bpWzFuaqzKmzALoxxFfPLBTweacQ4UcKbY5ps4StYn/8
	+uLUErVO1qJRHNt+nxngxbkQnrYxiur62Esort+SEzMMN2lLiEXEsitjpncQ1EnpDETNiHNqEQt
	eAWsrYLS4ugnKztxr+KfPh/h7iCKV/7F172MWWXe0m5qRdq7TUOahM/KpQ5M+9CLzO72qQPmJ2b
	rBmT5owgmYojWMJGlOWjarz69P2y0RTEDh0zcmXOqvCLvkF4uGDc1ZhmGHbZjWNbP6vqkc1bxX+
	95SUB79zlq8EgcLrZP05smJXtvoJjW9wr05Z9Q2jpdySWAilvGsjpxPw9Nsh5pTRX/adEbut7F4
	xKAcWwzmi2DEe8oT4gzM=
X-Received: by 2002:a05:600d:82f1:b0:4bf:3937:a9e with SMTP id 5b1f17b1804b1-4bf39370c50mr222197365e9.3.1798815829555;
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf2a0125d5sm671264415e9.0.2027.01.01.07.03.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:03:49 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] media: meson: vdec: ignore the IRQ while a session is torn down
Date: Fri,  1 Jan 2027 16:03:11 +0100
Message-ID: <20270101150311.1746-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <sashiko-outbox-294737@kernel.org>
References: <sashiko-outbox-294737@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_070351_777806_10F1C1BB 
X-CRM114-Status: GOOD (  11.71  )
X-Spam-Score: -1.9 (-)
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpJIGxvb2tlZCBhdCB0aGUgdGhyZWUgcG9pbnRzIG9mIHRoZSBhdXRvbWF0aWMgcmV2aWV3
LiBJIGRvIG5vdCB0aGluayBhbnkKb2YgdGhlbSBuZWVkcyBhIHYzLCBidXQgSSB3aWxsIHNlbmQg
b25lIGlmIGEgbWFpbnRhaW5lciBwcmVmZXJzLgoKPiBbTWVkaXVtXSBzeW5jaHJvbml6ZV9pcnEo
KSBjYWxsZWQgYmVmb3JlIHN0b3BwaW5nIGhhcmR3YXJlIElSUQoKUG9zc2libGUgaW4gdGhlb3J5
LiBUbyByZWFjaCB0aGUgbmV4dCBzZXNzaW9uLCB0aGUgSVJRIHdvdWxkIGhhdmUgdG8gc3RheQp1
bmRlbGl2ZXJlZCBkdXJpbmcgdGhlIHdob2xlIHRlYXJkb3duLCBhbmQgdGhlbiB3aGlsZSB0aGUg
bmV4dCBzZXNzaW9uIGxvYWRzCml0cyBmaXJtd2FyZSBhbmQgc3RhcnRzLiBBIHNlY29uZCBzeW5j
aHJvbml6ZV9pcnEoKSBhZnRlciB2ZGVjX29wcy0+c3RvcCgpCmlzIG9uZSBsaW5lLCBidXQgaXQg
d2FpdHMgZm9yIGEgaGFuZGxlciB0aGF0IHJ1bnMgb3IgYW4gSVJRIHRoYXQgaXMgYWN0aXZlCmF0
IHRoZSBjaGlwLCBub3QgZm9yIG9uZSB0aGF0IGlzIG9ubHkgcGVuZGluZy4gSXQgd291bGQgbmFy
cm93IHRoZSB3aW5kb3csCm5vdCBjbG9zZSBpdC4gSSBjYW4gYWRkIGl0IGluIGEgdjMuCgo+IFtN
ZWRpdW1dIHZkZWNfcG93ZXJvbigpIGVuYWJsZXMgSVJRIGJlZm9yZSBzZXR0aW5nIGlycV9zZXNz
CgpUaGUgcGF0Y2ggZG9lcyBub3Qgb3BlbiB0aGlzIHdpbmRvdy4gQmVmb3JlIGl0LCBjdXJfc2Vz
cyB3YXMgc3RpbGwgTlVMTAp0aGVyZSB0b28sIGFuZCB2ZGVjX2lzcigpIHdvdWxkIGhhdmUgZGVy
ZWZlcmVuY2VkIGl0LiBUaGUgZGVjb2RlciBhbHNvIGhhcwpubyBiaXRzdHJlYW0gYXQgdGhhdCB0
aW1lOiBlc3BhcnNlcl9xdWV1ZV9hbGxfc3JjKCkgbmVlZHMgc2Vzcy0+bG9jaywgd2hpY2gKaXMg
aGVsZCBkdXJpbmcgc3RhcnRfc3RyZWFtaW5nLgoKT24gNi4xMi4xMjIgd2l0aCBteSBsb2NhbCBw
YXRjaGVzLCBhIGJ1aWxkIHRoYXQgbG9ncyBhbnkgSVJRIHRoYXQgY29tZXMKd2l0aG91dCBhIHNl
c3Npb24gc2hvd2VkIG5vbmUsIGZvciBILjI2NCwgSEVWQyBhbmQgVlA5LiBNUEVHLTIgd2FzIG5v
dAp0ZXN0ZWQuCgpJIHdvdWxkIHJhdGhlciBub3Qgc2V0IGlycV9zZXNzIGJlZm9yZSB2ZGVjX3Bv
d2Vyb24oKTogdGhlIGhhbmRsZXJzIGNvdWxkCnRoZW4gcnVuIGJlZm9yZSBjb2RlY19vcHMtPnN0
YXJ0KCkgaGFzIHNldCBzZXNzLT5wcml2LgoKPiBbTG93XSBtaXNzaW5nIHJlbGVhc2UtYWNxdWly
ZSBvcmRlcmluZyBvbiBjb3JlLT5pcnFfc2VzcwoKUmlnaHQgaW4gdGhlb3J5LCBJIGhhdmUgbm90
IHNlZW4gYW55IGVmZmVjdC4gc21wX3N0b3JlX3JlbGVhc2UoKSBpbgp2ZGVjX3N0YXJ0X3N0cmVh
bWluZygpIHdvdWxkIGJlIGVub3VnaCwgYXMgdGhlIGhhbmRsZXJzIG9ubHkgcmVhZCB0aHJvdWdo
CnRoZSBwb2ludGVyLiBJIGNhbiBhZGQgaXQgaW4gYSB2My4KClRoaXMgdGV4dCB3YXMgd3JpdHRl
biB3aXRoIGFuIEFJIGFzc2lzdGFudCAoQ2xhdWRlIENvZGUpLgoKU3TDqXBoYW5lCgpfX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1h
aWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
