Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CA51606A325
	for <linux-amlogic@archiver.kernel.org>; Thu, 10 Dec 2026 14:15:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2hhm076n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AKfZLB1x
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6mqyQHQIZGHIXjrMQjexf1C7uAPS2bXYLzuQWlepppE=; b=2hhm076nVNPF+PWW2qwHA9TGf4
	S0eJTvA22eg/V6odwrAvqyqOnByoN8jaQzr8jyWpF3+2OzKTMMdWtMw9egLxvnq57oY0vWMGAum3k
	Y19M67lJVaAD/xiPkV1H6TFKpugnszphg63Jwemvw+vWJN5NA/zoq0kdqD33E4LO3n1SdqzGaSZN7
	RfCq6SdGhtwyuCKBZpybc+MyPltgzwOS7owktQUbYVeQ9kjmQciKghMlKHslk9z/Vi4BOy7XokqDM
	/mLW+jGrcaHSM9xAhfYNJrhLmdVJ9isFI80pHl7644yD9JUnyGZFPvbW2aQiyKUl5jGtYaFpDaite
	QYjH735Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbew1-0000000FRwg-0HsC;
	Thu, 10 Dec 2026 14:15:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbew0-0000000FRvy-1IRV
	for linux-amlogic@lists.infradead.org;
	Thu, 10 Dec 2026 14:15:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4F5CE62999
	for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05E121F00A04
	for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912147;
	bh=wOVDWH/r+uaGxWvlzdyzfjITS0/Kfucs5x/J89v/0z8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AKfZLB1xGmAQcp/Ss/Gj+wbsdkv/MniDANUBVJWiyqo4ENMMJjKh1q0msBov7gFVW
	 5P+1eJK2Srb7eEMKf6LB4xbE0qJ82cvwLG9T+2VaaaLXYEpljqTIgwg+eAaP/j/CBG
	 N4k2QwfXrdhkQLOWW4CfawZipOMrykn57ovtHNablYAYeiRebH6HG7igx/UeCoos45
	 ODO8nEpZezMCDUGOnYw5/503IxyS3RGZovgZ8tL4FDrMVvZdYWGYQNxLNmmPqo88Ih
	 eYp3COQuQN360zlNY+zi83s2clo76+lQeMJJWjp6b8dtrhzYTCUdCtJxS+u2d5GW6v
	 O4h/KaxARGyQA==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso6683381fa.2
        for <linux-amlogic@lists.infradead.org>; Thu, 10 Dec 2026 06:15:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHA2iT5pGfUzW1pz6nXCz99qyX8kavUTqWMXZu6HtRstRZaWPfy+/MaUPwIN4VqqB/3eOd08x3cP2Yx4nkB@lists.infradead.org
X-Gm-Message-State: AB4q+uEDjDvo+FsDe8tavAC26vY+Uj2b6jT6V4lnXeLQOdrhk+oI0W05
	vYO7zkna5L5D5T6aPG48GX19e/nfT+7cIINz50Bw1fVIoXPyr0kV/1VM7OAC8hF6OuBXC4DCuHC
	xFvwDFGNA1HLCkZlY1pAneBZRRFU9WXk=
X-Received: by 2002:a05:6512:33c8:b0:5c3:ab61:26e6 with SMTP id
 2adb3069b0e04-5c3b4a71951mr1617111e87.7.1796912145847; Thu, 10 Dec 2026
 06:15:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <179634912215.74470.18270513836413876412@163.com>
In-Reply-To: <179634912215.74470.18270513836413876412@163.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:15:33 +0100
X-Gmail-Original-Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
X-Gm-Features: Aa3M54o8uewpq7v6D2zeClBprzzkIwE7DsofpwOTIyv44m4hpO55p2scHdPJswc
Message-ID: <CAD++jL=NHjXaH5M-7EctUfN9YaaAYb1Q0b3qKKSsvEs3akN2vQ@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: meson: require PINCTRL_MESON=y for Meson8/8b
To: Pengpeng Hou <hppiscas@163.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-gpio@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-BeenThere: linux-amlogic@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-amlogic.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-amlogic/>
List-Post: <mailto:linux-amlogic@lists.infradead.org>
List-Help: <mailto:linux-amlogic-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-amlogic>,
 <mailto:linux-amlogic-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAyOjUy4oCvQU0gUGVuZ3BlbmcgSG91IDxocHBpc2Nhc0Ax
NjMuY29tPiB3cm90ZToKCj4gVGhlIE1lc29uOCBhbmQgTWVzb244YiBvcHRpb25zIHNlbGVjdCBi
dWlsdC1pbiBkcml2ZXIgb2JqZWN0cyB1bmRlcgo+IFBJTkNUUkxfTUVTT04uIElmIHRoZSBjb250
YWluaW5nIGRpcmVjdG9yeSBpcyBlbnRlcmVkIGZvciBtb2R1bGVzLAo+IHNlbGVjdGluZyB0aGVz
ZSBib29sZWFuIG9wdGlvbnMgZG9lcyBub3QgYnVpbGQgdGhlIGludGVuZGVkIG9iamVjdHMuCj4K
PiBSZXF1aXJlIGEgYnVpbHQtaW4gTWVzb24gY29yZSBmb3IgdGhlc2UgdHdvIGJ1aWx0LWluIGRy
aXZlcnMuIFRoaXMgZG9lcwo+IG5vdCBhZGQgbW9kdWxlIHN1cHBvcnQgdG8gZWl0aGVyIG9uZS4K
Pgo+IFRoZSBpc3N1ZSB3YXMgZm91bmQgYnkgb3VyIHN0YXRpYy1hbmFseXNpcyB0b29sIGFuZCBt
YW51YWxseSByZXZpZXdlZC4KPgo+IEZpeGVzOiA5YzY1NDQxZWM4MjMgKCJwaW5jdHJsL21lc29u
OiBlbmFibGUgYnVpbGRpbmcgYXMgbW9kdWxlcyIpCj4gU2lnbmVkLW9mZi1ieTogUGVuZ3Blbmcg
SG91IDxocHBpc2Nhc0AxNjMuY29tPgoKUGF0Y2ggYXBwbGllZC4KCllvdXJzLApMaW51cyBXYWxs
ZWlqCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2lj
Cg==
