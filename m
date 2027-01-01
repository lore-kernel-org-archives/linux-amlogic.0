Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B25F606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 13:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=idMTjyzJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gCNkzK/E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=4yngtnox2VYYFNV89QyMTSLgLtoeAav+vUj6CQPdkqI=; b=idMTjyzJNtVTM6JTrMPetH4hev
	TzhgHmIGYi8SKu9kBRFUopnVz5Tsi1fSwFKjZ+L+T2uobJ+FRYkzk/1iIX4sPGG3taRQQ6DbpP6gz
	/638Q1ZzYeBt1osRSaBfTxPpxjQuNYYdBQLXMF8n3St61e+DrbhU140uHJj8DYepP+OUEYxORbimj
	SGeE1K+XGMGBU3hWGvnk7glT+ahVM+E3EMAChXr0SVL7YBDXYifN4DfaBfKazCZFmsHNa1pqxhgGN
	VeBWi9ta/2ck0RVXS5+n+HaiM+9u4t21OgbEO33DkWL8z+zxjCwSUQ7wtBez/0NdVgxMkuGSNMXlF
	+rbvrczA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcOh-00000001Thw-1vYg;
	Fri, 01 Jan 2027 13:10:19 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjcIM-00000001Ic6-45f5
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 13:04:08 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so57896115e9.3
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 05:03:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798808625; x=1799413425; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
        b=gCNkzK/EVv2/VyC59o+z0Ojgj7KXjkRj2BVOcxFTw41W7QtL0K2lZOet5zmSgIdiVN
         8yM+6dm5R7yiccLrGkvxpcbuSXo83A6qc1Nh1s6+wkbAp5dUJZn4tqQh+UCXRuXoelyy
         NCAlj+Haa9UJtnBlB9LnEprNap6K1KJSrH6LnNfPdWNyY0R6zK8ABearevaeacVlKjaG
         2eWBP6ONMuw/CUTfQGtJruO5oylUKxWPrp8EPCOwPFu6dqGdMvgUVeT+VWCg9FAvkKiw
         1lSIuFiU5benLlZExQ7CIb8FNsmuz2NqPexdHIrRq2DxwfiVEbc4Y06iyf5T5DZfh5ff
         ZEUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798808625; x=1799413425;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tL1eTDwP4HbjswkYR8vVbs4WleHfK+OZ0Km8VeMVV6o=;
        b=Ur7uUaWTXMaJtOz6Em3Dkw0vktmBDXdHbYiwewSMwAtXqBEBWO/j8iiKMd3dYfSXkw
         7gQhZq2MT1pI7X40qDmgsA9s5sTAawCepE8q4mains6N/HSg09QkBwPjKslK8g4GGjAv
         LZ1iPi4Z0kOe8mpy+iwmF4ZEffl/PSDEq7LRqbtXpbCpOX8BRl7lsgLSKkPU00ZfB9Rj
         eMlDTBWebQhs3dWyf46a81OkAHOQSC7mqB/6orn/d9IPSm90DEwBq77exviPu8agFOjr
         czNt/C/W47bylV1+oxarC0eSPBGhieON1o55qNw+/TmWmSK6ZvY/Zvm71mboBV2QYtIu
         b6Mw==
X-Forwarded-Encrypted: i=1; AL+hErHnG1eoJRHLz4XYTrnFwxW6PnkebLVOy3YFyQOSzm/W+O3o3m4NlNMlOHBz4mj77GzA152Sa9JaidHwowtE@lists.infradead.org
X-Gm-Message-State: AB4q+uF7FAU04ZRv+nsT9MJiYuuogQjDY9/7smwUwX3GV3k5oGM7ze3J
	cHpRUsThCPuS/TX3UWnat8hZCCMkSwEIv7NBtgn5swBm6OIX0h4Kce2C
X-Gm-Gg: AZFdTZeIcDPv1X7S/4gUbQyL/zRvV7CC92hZfkELfkS5XqToYMZ2TLDiktr2wza9HNU
	U8wh/vgS+E/L5LYScFN0YreQLMRawvnYKrXedki2NH6czcsjklJjkfvzCZWH1UjOXrn9WAp42cX
	FUhTZQFuR/dQvsdNA3VaKKuzLuHWaZlHRHCeaOVBwdyW8jjMsK74yWTpBG91wsAiKuegXyxpuHF
	6QTqzE5vDcY67DCVKzGhe8iBMY8/nBMn/bVJc0CTDaJrjblRK85j2CCE88VC0cqyVKvm9TivgU3
	BaNnGkaO1eI8KAsHZIYCIPMJTs87CxotQzsdkzBcvCAEXXDEQp3UNytUUT+k//dgkgc8KdobLSb
	Y8GPnCqvjlwL37fENS8YgMjrSKPurnfWmcQYOZN/tCDv4UZ1SZ6Agjf2T7v/WYD7OEJD3VmSMN8
	EKBNZON3KAO3o1kVRUSLw/+t/hMQ6uyo/2GxOTX4T2NVwrO8CRSJ0B4HjM2FcDfr6QL99KCU1Uj
	IadQplv3au1QvOEDgakbUzn3SvrxZLSZ9Gy5uLWMtFEPfNQnWj1KfN057nDtR1U0zPJaSOpRrbv
	0ubQSxsCBx2UuaXpDtqR9RdMLVYehKsTUHG+ZjxE+9VJaG4FxWGzfs53j9yvOAPIFaTU5KeIuaC
	rkci8yZwz5A5Aids6Js00A3Fomll0cIHLoAbai/6E
X-Received: by 2002:a05:600d:8492:b0:4bd:cccd:44f with SMTP id 5b1f17b1804b1-4bdcf8b8a7amr330914375e9.28.1798808624767;
        Fri, 01 Jan 2027 05:03:44 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm1306492205e9.8.2027.01.01.05.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:03:44 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: doruk@0sec.ai
Cc: nicolas@ndufresne.ca,
	error27@gmail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: fix use-after-free of in-use frames in codec_vp9_rm_noshow_frame()
Date: Fri,  1 Jan 2027 14:03:28 +0100
Message-ID: <20270101130328.939-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20260627063905.79363-1-doruk@0sec.ai>
References: <20260627063905.79363-1-doruk@0sec.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_050403_785712_CB574087 
X-CRM114-Status: GOOD (  14.26  )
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

SGkgRG9ydWssCgpOaWNvbGFzIGFza2VkIGZvciBhIHRlc3Qgb24gaGFyZHdhcmUsIHNvIGhlcmUg
aXMgb25lLCBvbiBhbiBYOTYgTWluaSAoQW1sb2dpYwpTOTA1VywgR1hMKS4gVGhlIGJ1ZyBpcyBy
ZWFsOiBJIHNlZSB0aGUgYmFkIGZyZWVzIHdpdGhvdXQgdGhlIHBhdGNoLiB2MiBzdG9wcwp0aGVt
LCBidXQgaXQgY2FuIGFsc28gc3RhbGwgdGhlIGRlY29kZXIsIHNvIEkgYW0gbm90IGdpdmluZyBh
IFRlc3RlZC1ieSBmb3IgdjIKYXMgaXMuCgpTZXR1cDogNi4xMi4xMjIgd2l0aCBsb2NhbCBtZXNv
bi12ZGVjIHBhdGNoZXMgKHNlZWsgZml4ZXMsIEhFVkMsIGFuZCBteSBmaXgKZm9yIHRoZSBOVUxM
IHByZXZfZnJhbWUpLCBub3QgbWFpbmxpbmUuIGNvZGVjX3ZwOV9ybV9ub3Nob3dfZnJhbWUoKSwK
Y29kZWNfdnA5X3Nob3dfZnJhbWUoKSBhbmQgY29kZWNfdnA5X3N5bmNfcmVmKCkgd2VyZSB0aGUg
c2FtZSBhcyBpbiBtYWlubGluZS4KSSBhZGRlZCBhIG1lc3NhZ2Ugd2hlcmUgYSBoaWRkZW4gZnJh
bWUgdGhhdCBpcyBzdGlsbCBpbiB1c2UgaXMgZnJlZWQgb3Iga2VwdC4KCkNsaXA6IDYwMCBwaWN0
dXJlcyBhdCA3MjBwLCAyNzkgaGlkZGVuIGZyYW1lcywgbGlidnB4LXZwOSBpbiB0d28gcGFzc2Vz
IHdpdGgKLWF1dG8tYWx0LXJlZiA2LiBEZWNvZGVkIHdpdGggZmZtcGVnIGFuZCB2cDlfdjRsMm0y
bToKCiAgd2l0aG91dCB0aGUgcGF0Y2g6IDE1MiBmcmFtZXMgZnJlZWQgd2hpbGUgaW4gdXNlLCA4
MTIgImNvdWxkbid0IGZpbmQgVlA5IHJlZiIKICB3aXRoIHYyOiAgICAgICAgICAgbm8gZnJhbWUg
ZnJlZWQgd2hpbGUgaW4gdXNlLCAwICJjb3VsZG4ndCBmaW5kIFZQOSByZWYiCgpUaGUgc3RhbGw6
IGluIEtvZGksIHdoaWNoIGhvbGRzIG1vcmUgQ0FQVFVSRSBidWZmZXJzLCB2MiBzdG9wcyBhZnRl
ciBsZXNzIHRoYW4KMiBzIG9uIHRoaXMgY2xpcCB3aXRoICJObyBkc3QgYnVmZmVyIGF2YWlsYWJs
ZSIsIGFuZCBubyB2ZGVjIElSUSBjb21lcyBhbnkgbW9yZS4KV2l0aG91dCB0aGUgcGF0Y2ggaXQg
Z29lcyBvbi4gTXkgcmVhZGluZzogdGhlIGZ1bmN0aW9uIHJldHVybnMgYWZ0ZXIKb25lIGZyZWUu
IFdoZW4gZXZlcnkgaGlkZGVuIGZyYW1lIGlzIHN0aWxsIGluIHVzZSBpdCBub3cgZnJlZXMgbm9u
ZSwgYW5kIHRoYXQKYnVmZmVyIGlzIG5ldmVyIGNhdWdodCB1cCBsYXRlci4KCkZyZWVpbmcgZXZl
cnkgaGlkZGVuIGZyYW1lIHRoYXQgaXMgbm90IGluIHVzZSBmaXhlZCB0aGF0IGhlcmU6CgotCXN0
cnVjdCB2cDlfZnJhbWUgKnRtcDsKKwlzdHJ1Y3QgdnA5X2ZyYW1lICp0bXAsICpuOwoKLQlsaXN0
X2Zvcl9lYWNoX2VudHJ5KHRtcCwgJnZwOS0+cmVmX2ZyYW1lc19saXN0LCBsaXN0KSB7CisJbGlz
dF9mb3JfZWFjaF9lbnRyeV9zYWZlKHRtcCwgbiwgJnZwOS0+cmVmX2ZyYW1lc19saXN0LCBsaXN0
KSB7CgogCQl2cDktPmZyYW1lc19udW0tLTsKLQkJcmV0dXJuOwogCX0KClRoZSBjbGlwIHRoZW4g
cGxheXMgdG8gaXRzIGVuZCBpbiBLb2RpLCB3aXRob3V0IGEgbWlzc2luZyByZWZlcmVuY2UuCgpD
b3VsZCB5b3Ugc2VuZCBhIHYzIGFsb25nIHRoZXNlIGxpbmVzPyBJIGNhbiB0ZXN0IGl0LgoKVHdv
IGNsaXBzIHdpdGhvdXQgc2hvd19leGlzdGluZ19mcmFtZSAob25lIHdpdGggMjYgaGlkZGVuIGZy
YW1lcykgYXJlCmJpdC1leGFjdCB3aXRoIHRoZSBzb2Z0d2FyZSBkZWNvZGVyIGluIGFsbCB0aHJl
ZSBjYXNlcywgMzAwIHBpY3R1cmVzIG9mIDMwMC4KClRoZSBjbGlwIGFib3ZlIGlzIHN0aWxsIGRl
Y29kZWQgd3JvbmcgaW4gYWxsIHRocmVlIGNhc2VzLCBidXQgdGhhdCBpcyBhCnNlcGFyYXRlIGJ1
ZzogdGhlIGRyaXZlciBvbmx5IGxvZ3Mgc2hvd19leGlzdGluZ19mcmFtZSA9IDEsIGFuZCBzdGFy
dHMgYQpkZWNvZGUgaW5zdGVhZCBvZiBzaG93aW5nIHRoZSBmcmFtZSBpdCBhbHJlYWR5IGhhcy4g
V2l0aCBhIGxvY2FsIGZpeCBmb3IgdGhhdApvbiB0b3Agb2YgdjIgYW5kIHRoZSBjaGFuZ2UgYWJv
dmUsIGFsbCA2MDAgcGljdHVyZXMgYXJlIGJpdC1leGFjdCAoOSBiZWZvcmUpLgoKVHdvIG1vcmUg
cHJvYmxlbXMgYXJlIHNlcGFyYXRlIHRvbywgYW5kIEkgaGF2ZSBsb2NhbCBmaXhlcyBmb3IgdGhl
bTogdGhlCmRlY29kZXIgbmV2ZXIgcmVzdGFydHMgYWZ0ZXIgaXQgcmFuIG91dCBvZiBDQVBUVVJF
IGJ1ZmZlcnMsIGFuZCBpdCBkZWNvZGVzCmZyb20gYSBub24ta2V5IGZyYW1lIGFmdGVyIHF1aWNr
IHNlZWtzLiBXaXRoIGV2ZXJ5dGhpbmcgYXBwbGllZCwgYSBvbmUgaG91cgpydW4gaW4gS29kaSB3
aXRoIHNlZWtzICgxNjYgcGxheXMsIDMzIG9mIHRoZW0gVlA5KSBoYWQgbm8gY3Jhc2gsIG5vICJj
b3VsZG4ndApmaW5kIFZQOSByZWYiIGFuZCBubyAiTm8gZHN0IGJ1ZmZlciBhdmFpbGFibGUiLiBU
aGF0IHJ1biBkb2VzIG5vdCBkZXRlY3QgZnJvemVuCnBpY3R1cmVzLiBJIHBsYW4gdG8gcmViYXNl
IHRoZXNlIGZpeGVzIG9uIG1haW5saW5lIGFuZCBwb3N0CnRoZW0sIG9uIHRvcCBvZiB5b3VyIHBh
dGNoLgoKVGhlIHRlc3RzLCB0aGUgYW5hbHlzaXMgYW5kIHRoaXMgdGV4dCB3ZXJlIG1hZGUgd2l0
aCBhbiBBSSBhc3Npc3RhbnQKKENsYXVkZSBDb2RlKS4KClN0w6lwaGFuZQoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5n
IGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtYW1sb2dpYwo=
