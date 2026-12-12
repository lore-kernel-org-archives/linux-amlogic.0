Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E17D606A31A
	for <linux-amlogic@archiver.kernel.org>; Sat, 12 Dec 2026 23:24:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ce3UbQ/Y;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=fkH1J/gH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6BhJpKwwllyAHUwZ+5jcrYcf8vN+88V/5xHs71jP8Iw=; b=ce3UbQ/YpcVPkcB0crBWM1iXtO
	disTBcgpg/nh27AR7kClz4HjjNe6I5aDnkKRs1MLr6mgGS815MDjadjKguq4p0DyjTKAQDM+88ify
	OZuVepcErJ+/IN1tR8M/x54X0CFlys1saFseWuUqr85jgf8tMk5YQ5mj3RF5BmgtcYe9fjSJkBdsx
	3Pw7ZdP68Gr9/mDV4tNQpRq6W6yumG0pMYESMtIYAtHESXunr+zxvE6NkBerc/91DtUmUAAHJ3Rde
	GR+ambSKQZIgo4mfiCD8F46AzRIBiKaikHZXZmNJgRrjmUhIc/ZhssbQuZeaejGXQnfv+fTRZsg3j
	uWd1SGPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWS9-00000003k07-0T7T;
	Sat, 12 Dec 2026 23:24:33 +0000
Received: from mail-yw1-x1132.google.com ([2607:f8b0:4864:20::1132])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcWS6-00000003jzC-3Gbb
	for linux-amlogic@lists.infradead.org;
	Sat, 12 Dec 2026 23:24:31 +0000
Received: by mail-yw1-x1132.google.com with SMTP id 00721157ae682-8b2d14968c9so17528547b3.0
        for <linux-amlogic@lists.infradead.org>; Sat, 12 Dec 2026 15:24:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797117869; cv=none;
        d=google.com; s=arc-20260327;
        b=VNFWOLN2g2UfuscnuZ5/vpCzDAkSrRYblmbeq3wNdzayf3nEn3TIm9TI6FtTUo3TBl
         FmzslR1TGuc/Xqwj5PKOfNkozYu/1N7M6+EuSVBsqspdnf09Arzs4IjM88MFF6vwILv8
         ocdrW/1AiDpSZaR/s0rQu1uu6v3+ORIZoPh9sbMYtLOUf+r/K9BxKT7DjlxOmFtv1ft+
         XeBEf5WaNWkiyKLNqqZOOZwwzgj4J/RimUQO7UxNlKHLE6ckd4VjGhAnFhKgJcFZCybn
         PsOuWXgB0d5NqgRQgwxBSu8qa1TiC92+zYY+zRGptM/yg+Bc6b7yUhMbuPHeCp2Qeu0p
         SCVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        fh=woIpygbGDejXyY7Hf7wqwgArTfmNFrXKlHCXoVfRnoc=;
        b=Fd7FSbo5l2rlMp0b6FvHhKHMeHIlJUdnbPTrXR6fjuvO8uTJurc2tLW3g4Es5t1WVa
         HOjkmktFt+Zow3C35ezayuXJ2bO0ouvD/y6z5XXLzFRNFSVju9dJFQPXeigXYurkZDfV
         vlHSMBB/0EhIZIzvPgkLf3/QwiwxdSNAvZOvfmDeKfDCghfB8tzwQXrem+OTZi005QRh
         RCevTaP2MrBxyze7g50J87+UWk/W4wSq55EL1RWwXCt1IaHUwFZg7Va7nDTKxwCQsl9C
         UXprtzTJc8Vtv1y9vF8N1XSLUHwJBSbjVZDRNwxSXKzapf6RgXEx4JVRMAXgzzaUxOTS
         GfMQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1797117869; x=1797722669; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=fkH1J/gHUYShwFabSNQwi3+OoMoi5CDXHE7q5M3gNU4VwQzvMnwUOKuvIfn8+vL0mp
         onBxQ3W2M/O35d6wC9qfwXqJN2cXzjCW9BDuRQhyxe1tSgHBbb3ksdYOgID08bF6yK9u
         XOOyza2yw1vUPI1GF3AMxjC/SAKfA6ko6YydcgiME7of8U7B77ShxpgYrh1J6essW63X
         vNjSsc/mboG2cXjbWdzk9MnWUGRTdW3Ot/+J2Xxxx6XOcBCTTq42scVhzQI4ViIxFvLn
         8AzUPqzly7UL8yWu8e4CYbvowRxKlqBNB7iHirKcO7Ob5/Sag4I7uCb2/JYiWRjY4MUD
         NSzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117869; x=1797722669;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bd03oK8xDuF0iHW+VJBAN3P6TJ1XPV9ZgBjWVrKMi4w=;
        b=nL0ZmMMqAB1j6d3pJwpkV7KcT4yP8tNvuUxdemI/luoq485dkPgF/nrf2zT3i9cHEw
         AlVXc0lKPDHHnKArrkLPJ5LLXXlwrhLe7cm6H/M4FgRheODoJmvSFTD1GKRi2l8vfkOU
         4ZHYAKNLPCuNg4kj6gTkLomYv0t+0jDB3LM9wYJZZ/3BiRZIlydNoFAE3he1y0VNqLKl
         JT7STHn/BGKT/FIzr/qzhKkzWIf9tTOD64lqS8Vq1FAiq+u1rzEz35pWfZUQmtGCtOmd
         K8JjgbvophpgMxgLCFRjneizCAryU4kN0HSnipmhRL4FCum4yQhBCELIag01KwhlYW3j
         o9IA==
X-Forwarded-Encrypted: i=1; AL+hErGRxvtCQdlRmr8O8szutd9qYm6dPb6AmcyynzIYGQPHurQOX9cBlMZ5cM5QO3qBt65pX0jHMU9LvhZBX+Nq@lists.infradead.org
X-Gm-Message-State: AB4q+uGxLK7yNxYILXMq42jxOxFO90wSgfGwix72e/gRTL8Gzb8kdrkO
	xHPrLyBEwCKoo0SQWAhPrScXbqfKJLrfFP6w/2PYy8BbMsBZF7hVbg2a4u05AHAF6xMcvSUrh6r
	bKQ3lceyj4gGb8APZDKNb3TosmZaA/bo=
X-Gm-Gg: AZFdTZfUpxzKI3G2VbUPlIB8nkcUZRBdpzZEnSMkU2+fCedmVJ+C3qxHMw0Klv5c+20
	reIFo5cyUubj8R0fNTpyi/8y5Y8v1mBMN2XyrESLiYe7dzD/QAz/dKSh8ylMnopsHE3+kcOofD6
	WGY911BfNznKUmEIv9QA4cTAUJzvMVQSVrZJAU/n7TcGz77HfMv4vTqNNSByFqpzpyy4PJfi5uz
	+s+SFTq342/7rnVTSuEebVDmN2zayHpbRAX+sDoYJjRqcQDnRxArZwr93rh2PYBKVxKxoCBiE+E
	i4HVnAd4LC1YQP5w0Wj4kYGI4beJUGW80J9MJ910qpU9jB/b7NoVbGZUzCwPRcKxHINuGTUVx6Q
	o6hjupvM1em0p2x/pJzG+4f6+vFUqSR7xeAwbdG/SojuuUbt9UPvvSqYlI+FMGx7PkQ5LhA==
X-Received: by 2002:a05:690c:86:b0:8b4:d0ea:ca9d with SMTP id
 00721157ae682-8b77757369emr5032917b3.25.1797117869335; Sat, 12 Dec 2026
 15:24:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Date: Sun, 13 Dec 2026 00:24:18 +0100
X-Gm-Features: Aa3M54o4T_nK_XXZVdFKHUPvC7__uEE8sbJOrjs5VoTWCB44qccxH6lRqEEle-s
Message-ID: <CAFBinCDKt5px_Ot+X6VhtcTozmVjQKV4FJhWA7DGPkHmXZxhAQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com, 
	jbrunet@baylibre.com, linux-mmc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_152430_819409_6F88C3F8 
X-CRM114-Status: UNSURE (   9.75  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMjowOOKAr1BNIFBlbmdwZW5nIEhvdSA8aHBwaXNjYXNA
MTYzLmNvbT4gd3JvdGU6Cj4KPiBtZXNvbi1teC1zZGhjLW1tYy5jIGluaXRpYWxpemVzIGFuIE1N
SU8gcmVnbWFwIHVzaW5nCj4gZGV2bV9yZWdtYXBfaW5pdF9tbWlvKCksIGJ1dCBNTUNfTUVTT05f
TVhfU0RIQyBkb2VzIG5vdCBzZWxlY3QKPiBSRUdNQVBfTU1JTy4gVGhlIGRyaXZlciBjYW4gdGhl
cmVmb3JlIGJlIGVuYWJsZWQgd2l0aG91dCB0aGUKPiByZXF1aXJlZCByZWdpc3Rlci10cmFuc3Bv
cnQgaW1wbGVtZW50YXRpb24gYW5kIGZhaWwgdG8gYnVpbGQuCj4KPiBTZWxlY3QgUkVHTUFQX01N
SU8gc28gdGhlIGJhY2tlbmQgaXMgZW5hYmxlZCBhdCB0aGUgbGlua2FnZSBsZXZlbAo+IHJlcXVp
cmVkIGJ5IHRoaXMgY29uc3VtZXIsIHJhdGhlciB0aGFuIHJlbHlpbmcgb24gYW5vdGhlciBkcml2
ZXIgdG8KPiBwdWxsIGl0IGluLgo+Cj4gVGhlIGlzc3VlIHdhcyBmb3VuZCBieSBvdXIgc3RhdGlj
LWFuYWx5c2lzIHRvb2wgYW5kIG1hbnVhbGx5IHJldmlld2VkLgo+Cj4gRml4ZXM6IGU0YmYxYjA5
NzBlZiAoIm1tYzogaG9zdDogbWVzb24tbXgtc2RoYzogbmV3IGRyaXZlciBmb3IgdGhlIEFtbG9n
aWMgTWVzb24gU0RIQyBob3N0IikKPiBTaWduZWQtb2ZmLWJ5OiBQZW5ncGVuZyBIb3UgPGhwcGlz
Y2FzQDE2My5jb20+ClJldmlld2VkLWJ5OiBNYXJ0aW4gQmx1bWVuc3RpbmdsIDxtYXJ0aW4uYmx1
bWVuc3RpbmdsQGdvb2dsZW1haWwuY29tPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dp
Y0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtYW1sb2dpYwo=
