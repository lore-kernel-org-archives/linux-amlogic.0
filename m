Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A1C606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 23:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W+5Aytel;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=qJX4GgGv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ww+i9V+O0ZsQgpd10g1PgtGcpWVxallAH+qEZggwmno=; b=W+5Aytellp/Jhd/0RMvmxImyNy
	jhiaEVuov1cmTBQfK8dR4BZOuhWfSCYgQ41Hldkq7oUdwQ0oZVgHe4iQvURnqibVAPX9JdLEwV5tB
	LxFBrU6QkVMMXa/c4L1arF1XJEQl3j8hp5BcKdVZELNN2F81d5rJhXqQLSG75bayLwfx9aVLl3+5H
	w5LcPQPqKpr1VegWXxMTDrLjIZIgHXSU8FIO41nGBOw//xSXT0DOt65UgNxe9qHXVsBL3qK2ECSLB
	fVXnnLRB6tKt+PHYdXCqt/K0qryqhMYhLTfz91X8c7rDZ5nXsDFQvyoRnmEOVqzLHk6vtAhpZlazv
	d8e3QyPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWDP-00000003j2e-2HGg;
	Sat, 12 Dec 2026 23:09:19 +0000
Received: from mail-yx1-xb12b.google.com ([2607:f8b0:4864:20::b12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWDM-00000003j1q-3RGG
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 23:09:18 +0000
Received: by mail-yx1-xb12b.google.com with SMTP id 956f58d0204a3-67df3b1ca06so2147438d50.2
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 15:09:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797116955; cv=none;
        d=google.com; s=arc-20260327;
        b=iCpKv91W0oF8tm0yph6i5I4FGRnGFdZ/DgmvYQw3yVETgM+pSojmTBu1waBSmg5WWn
         Up3ykPKzNAaxlHQHs/I4czLVB/dXksWnwrf1eIgwqc3dmxddTsbOPg8pLIVSedY7SjaP
         blhPW9vm3ECFfcuPIdio04PoHK4Wis8jCWiedTS4ZQqO7XqwZyQDJrcxyIa/IA0Bg03n
         ekVIhCyySzFixk7s9IQBRPh0hgDsr0Y9b/dqj6wvhTiFjNhIAbG389EmwU5H0Kc1vvWB
         UFTM9C7mcD2x3+WdexqbG2PdLe+b8IfZkZmUJL5RrZESD9CW/a6L61bxHsGmUmUwLa41
         LYMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        fh=tFefKfUyEqf5Nc+qcVS0GTsTcJoteNO9CW7Ev4GcSVU=;
        b=EFU2k13tsBTPCHdLKdC3YKZ6AmowsWYEyI/v+dpiyX1p/+nVpZs1kQBm6TKfUHpFna
         j/U8Gm4lCY7siWTJe59cReMLxljm4uNoMpWnzcK6farbIr/x+oQhKHsEPL1+yf3a2XjY
         nWPlAtBKAIRcBgFYh7vALvyTJGqipBcHmdy2a/jyd99hEY+si0b4IRsmGilGs99esCQQ
         XJO2smaURKAUjOwekwOJ62kh2HAVLcgVsZX0PtzubGWre/88wlgaX6vJSvOfvt+Afdg4
         NcNut9LkKbfExpUHz8+MG/abqt3Nw9PpjPhPqdiU3n6esDwX4qbcixGj5/HSKioG/ikZ
         zb2Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797116955; x=1797721755; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=qJX4GgGv1n8EquO4a71GS2U/5ci+FJbgtKw+CearrEy3z7EZGaBJ02/t9wGL7jQmvh
         SFH+Kj87+eSZzI3KnjeF9ej1o7Waux8XzYYEUJpFnW1csjsAvJ1ny67p9Zp2TAl7kvjm
         tTstYKdNrVBhBRtedPLGIrTLU8RpOHfd2kA1mlop85FaViZwnvMYhvKVHtCjy4ZimS6T
         sGMNITMHuwrpJCNO1Wl8zxH8wm4murk3fgtJkXp5ZFctSMHax39leAPRZCcKcNjfT7SX
         Lf1oJ8f+Uj4JJaVIuzk+ZXy/3L/7oTiunl3nkl6oxdK8vxvO5maVsgZi7nESP637So1o
         M5Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797116955; x=1797721755;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MtUzYXujalm2kfWTYjjI1F2nNEs9MUs9xzIWYgyA+w4=;
        b=UAjkVUc8Pr91DUY23uZH+sszD630rPjdvkxZxfEmPZpWl1otWcVtywV0f3AaqflBXA
         9RXc1pmCi8IRBW9jAyHAtw5HHUIgR/yB9jSkJ6ZqWLhZisssraflXDwhBKpNuotTSuhm
         EhgdY6ePZLZim0RVwmjdeEzqIObl8tLKp4yrwNQZJ5qovrw7sK0Q9qgQo65uJe0P7a3K
         azZBnFtG+pskVnu9qMXhaGvbVc7lvs7C2n/RyBB9gDbTU5OfCdx9YK9rxLuvG+lIAoNr
         3xgApf29qFQgaSxnonnmhoUpiaYf+TnzYP7srdtkJSKVcCXD8rwTw5PqGw1E6fIXiD1d
         FgyQ==
X-Forwarded-Encrypted: i=1; AL+hErEaXtzUeZ5ueo6p+WY5DBkbrUoWvRitiE87briS6m/YgEBp32mjjZ7ZL8vsNm9lZNtsj6ztRGzn2FCVwXqm@lists.infradead.org
X-Gm-Message-State: AB4q+uHCFQ9vFylsuMxbD7UioQV0VZvZmS5cE1vO9DGuSJ1lBlCeNsBR
	cq+dnqSXnXWmDHnxj3GjinTkRwx2yFR/WN/u7kahxF6ltc1zAb+rd97jOpkU5FJ+WlTEPfqpeMp
	aRU90DW4dVmSO22vU4U3QimUXx+8pdbo=
X-Gm-Gg: AZFdTZfQkyDsHC5izFzioDmRfjYIZfmFjUDrd34At9iMWUZIod6bCKjMmSWSvl4gBid
	uzVjyT7TJqtm6XqYCUoyfDGLW8VTXMmTmtb5SJZLfYinr2M68uu5XZymLEVbqVHZ6ETeEhgXxio
	sfpbz6zOn84lKNoWPIAy4E3l2HOF0JSBv3JPecbEqjkQTwjce62UuV7g38NBEy/TMHFYZY833nP
	A5OJSML1CTiJKrmJvvpo4JgYOaoe45nsy/GmqPSJJcsbxaXVZGt05pIgDGYIe/RajxsO+VTyWsR
	YL/+Xjjawpp5pPDeAlT+o8/ldNhr81UimVwtUJ9Sgm6Ej8m+JM5u5m9uTnLm/3CGZGGHvgcLp76
	QgPtNkND5fAqOn0acm/M41nShjmT/8FalAw9I9cjzfEZQEYObuF5iRiSOig3+0RrUnx3A+g==
X-Received: by 2002:a05:690e:4799:20b0:680:4421:864a with SMTP id
 956f58d0204a3-68067e3df73mr391635d50.70.1797116955105; Sat, 12 Dec 2026
 15:09:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209161130.Qz2Vnt0p@linutronix.de> <20261210070207.367475-1-shanshanzhang711@gmail.com>
In-Reply-To: <20261210070207.367475-1-shanshanzhang711@gmail.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:09:04 +0100
X-Gm-Features: Aa3M54ojGu8Ax0SRqZLqJ7RsqylMOSZVjjJIFTFt6C2f_xTEzI0GGAtoOZ1E23M
Message-ID: <CAFBinCAHzqdkbLHXB_8DzC_Wfeaypn68uz_=pcZkyZ2vNFwUNQ@mail.gmail.com>
Subject: Re: [PATCH v2] mmc: meson-mx-sdhc: move IRQ handling to threaded handler
To: ShanShanZhang <shanshanzhang711@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	Xin Yin <yinxin_1989@aliyun.com>, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org, linux-rt-devel@lists.linux.dev, 
	baijiaju1990@gmail.com
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_150916_900833_A5ACAD42 
X-CRM114-Status: GOOD (  10.59  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-1.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTAsIDIwMjYgYXQgODowMuKAr0FNIFNoYW5TaGFuWmhhbmcKPHNoYW5zaGFu
emhhbmc3MTFAZ21haWwuY29tPiB3cm90ZToKPgo+IFRoZSBJUlEgaXMgcmVxdWVzdGVkIHdpdGgg
YSBwcmltYXJ5IGhhbmRsZXIgYW5kIGEgdGhyZWFkZWQgaGFuZGxlci4KPiBUaGUgcHJpbWFyeSBo
YW5kbGVyIHJlYWRzIHRoZSBJQ1RMIGFuZCBJU1RBIHJlZ2lzdGVycyB0aHJvdWdoIHJlZ21hcAo+
IGZyb20gaGFyZGlycSBjb250ZXh0LiBUaGUgcmVnbWFwIHVzZXMgc3BpbmxvY2tfdCBieSBkZWZh
dWx0LCB3aGljaAo+IHNsZWVwcyB1bmRlciBQUkVFTVBUX1JULgo+Cj4gVGhlIElSUSBpcyBub3Qg
c2hhcmVkLCBhbmQgSVJRRl9PTkVTSE9UIG1hc2tzIHRoZSBpbnRlcnJ1cHQgd2hpbGUgdGhlCj4g
dGhyZWFkZWQgaGFuZGxlciBydW5zLCBzbyBhIHNlcGFyYXRlIHByaW1hcnkgaGFuZGxlciBoYXMg
bm8gYWR2YW50YWdlLgo+IE1vdmUgdGhlIHN0YXR1cyBkZWNvZGluZyBpbnRvIHRoZSB0aHJlYWRl
ZCBoYW5kbGVyIGFuZCByZXF1ZXN0IG9ubHkKPiB0aGUgdGhyZWFkZWQgaGFuZGxlci4gVGhpcyBh
dm9pZHMgcmVnbWFwIGFjY2VzcyBmcm9tIGhhcmRpcnEgY29udGV4dC4KPgo+IEtlZXAgdXNlX3Jh
d19zcGlubG9jayBmb3IgdGhlIHJlZ21hcDsgaXQgaXMgbm90IGhhcm1mdWwgYW5kIGtlZXBzIHRo
ZQo+IE1NSU8gYWNjZXNzZXMgYXRvbWljLXNhZmUuCkJlZm9yZSB0aGlzIHBhdGNoIC51c2VfcmF3
X3NwaW5sb2NrIHdhcyBmYWxzZS4KV2hhdCB0aGUgcGF0Y2ggaXMgZG9pbmc6IHNldHRpbmcgaXQg
dG8gdHJ1ZSAtIGl0J3MgZGVmaW5pdGVseSBub3Qga2VlcGluZyBpdC4KUGxlYXNlIGNvbWUgdXAg
d2l0aCBhIGJldHRlciBleHBsYW5hdGlvbiBvciBkcm9wIHRoZSAudXNlX3Jhd19zcGlubG9jayBj
aGFuZ2UuCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwps
aW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxv
Z2ljCg==
