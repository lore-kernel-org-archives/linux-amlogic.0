Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAE15606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nJ9vOANY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dAVKd8UC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jMuUzWDqOozaJn1ckOmU1Rx5iDIGsqwVfWVzcq25frk=; b=nJ9vOANYNXG8wEfK3KRmVoeGx1
	ThMwbN9WulasF18rtfuY+x1S5z4hkM24mgG+eapbOC5O5MJ5f3aYj3LPPv6o4gx/JRugWhV0vxp74
	uSTHW2wciumLu/2JfwDQUgJ4+zx+a6BOqMLYzD14o4+rSF3ZIEDYlq3nkYFh1YqUQNNcGonAmKetu
	rbqPIACVS5sg1TADtUosc7Zh4/asY0csoLSCVLjQc2qppzsKi1Xz/35qgz0IVdVceR/bYnD0Ic6tn
	m+0tl3mJpNYZbWi8jLwMvoPVyuodHu6Sfc9Iv1+8+rR1cseEfGaMULGCDUmQMailR+lK4KzK1oSeu
	6fYBVmKw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkL-00000001k4k-1Tbv;
	Fri, 01 Jan 2027 17:48:57 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jV8-3FDq
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:33 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-49d05d51553so61793445e9.2
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825651; x=1799430451; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=dAVKd8UCC4sPpgj9XWoLO6YNDLu5FiZEOa/VporoCcxcUKg4HYLAq7WCHXXs4evnP8
         XfBLeyCTGgXXAgKUk5HvvGUxi/bywUssAp+b964ixjxeGxFoey4vRBZjPfebUN0EkPQ2
         2ky5ZaTX87Pq9iYpUiqJdPJ5dPq4quHaMHbl2ximWgd4qQhQ85uAGJKXMy0BIzzhh+ng
         NNl5ylvEaJ8ItSfoJYW4PteyBNP7x4LZYKUFA7OVOgnYshxDk9nJLEcfwme6mtqQBeHc
         kqPN7dgOhFogp9HRuUjn5P/bYknB0sUzdrEwEpAVeBMs2a3Q42RNt5uR41b9irWf2U5v
         Abqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825651; x=1799430451;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BNbysCFqb5qOWt91wLzlXbotc7TCn3Qwr9AfaCKWymE=;
        b=21cvjSzc9ovCWNOEHVtXl3gXIdm3J0OhWqLLRtW/GOQ7Mg8/Ycu1tF2o0J9Tm37eET
         L7mddQs4XxGLPRSf0/9yarYQ2kTzW4rKYUQw+6FPFV+UtsAT7zTXnQ1oDArsGp10y6Jr
         ryTaZMCvoetlX6K9rq7JWh5K54B4SU+CF5PwIeEYBWcXzQVJ4QUY1mW+hHaGl2kzB5Nw
         zNlcW0okVynF8a3wGIvoCq/m2XKJz9SXNYixw5IxIYvZCmhc6YJLXz1XwhKlTdOfh+Cm
         nKkR5gDmBcGkrEosPjDyBbeIZodY5rbGcnqTYUcJfsQ9OBhTvjDo1HP/yazRZtPiTzNG
         Znrg==
X-Forwarded-Encrypted: i=1; AL+hErF9nkVrqaemW5h5NIdoMaxf0G0iv5CoPMHFWLB4RVeIyVf3mSLXk2duLeNNiMOTgBCUoiC9BTmgPXYsFsGn@lists.infradead.org
X-Gm-Message-State: AB4q+uE+SajMNJIMU/t7sMxzgj8CHVjP4FM6QlUQcL3DbF8o8hs4vwIs
	zFH4OqVAAa2YDFlzGdJ6nGHar8p2kq69V+XbnDdfBwunPfujsOnl3MWS
X-Gm-Gg: AZFdTZeYGFev9xbSnAmyuVEFzi1iHvnKlN+5VWWKwO4OU31oMZAgL0NL78DNC46ASui
	4XrLmVEM83pw0buWWwRIkGYvqi+YjnrDG8Ce4CInK9rXPDO5tYR4eBPxzL50mX+/n3XEC8TaT2G
	MSzLU67M11crGeraN5YmtKL4IqakdUZwogAxrouy46OPuoi/YhaX/lkbcyWPUbKGYnVM4lufNuT
	b7bYKEjiDd3Nc5iSsKKzviE5wl5GYk+iq/LwJmFJV4+8IZDSBNQJo9uqoeXq+KXWoc3FEa/OsCB
	d3Emaz6r4nZvYZ/qhKrzZNjrJL+Bau06voHe3tlrvG1zG5ck7vNt0jVNtMl3Ff6lOV4puiQ3Rxi
	4ksenwXcJG0TaDhuEOT/VzRb3f3xcyxa47h03uTD5dUdhUGGM9WSVCeQKASnIcz8V8ME7EmEgFW
	cEXjr5JbFiMcMqXT7B0r6Tj1OSyvjXIAY/9Mf5mv61e9zEsqfnQ9UxV1GuGkslCtKk+diqDYXqG
	OhPBAox78UTKvnRMj3oUaBJglBg7vMnJxf7xkBrb2LwaY4hqxlBDQpvVPXqxqA7usbpDKZvtGp7
	ELh3W0HS62biC3PY/u9aAiN2Quj6Epc4iBATuaa8QQmfbPpxjHl62FbafEIKmmSFq7fPQAA3E74
	MXFzTzhBn+3/hWchTARBaG4p92f65ue1+6M8UGucW
X-Received: by 2002:a05:600c:c107:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bdcf8ba145mr400043375e9.9.1798825651278;
        Fri, 01 Jan 2027 09:47:31 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:30 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 01/10] media: meson: vdec: do not clear the isolation of the HEVC core
Date: Fri,  1 Jan 2027 18:46:50 +0100
Message-ID: <20270101174659.883-2-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101174659.883-1-sancelot88@gmail.com>
References: <20270101174659.883-1-sancelot88@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_783068_6350FBEF 
X-CRM114-Status: GOOD (  11.73  )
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
Cc: neil.armstrong@linaro.org, nicolas.dufresne@collabora.com, martin.blumenstingl@googlemail.com, khilman@baylibre.com, linux-staging@lists.linux.dev, linux-kernel@vger.kernel.org, doruk@0sec.ai, gregkh@linuxfoundation.org, linux-amlogic@lists.infradead.org, mchehab@kernel.org, sancelot88@gmail.com, linux-arm-kernel@lists.infradead.org, jbrunet@baylibre.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VkRFQ18xIHdyaXRlcyB0aGUgd2hvbGUgQU9fUlRJX0dFTl9QV1JfSVNPMCByZWdpc3RlciB3aGVu
IGl0IHN0YXJ0cyBhbmQKc3RvcHMsIGV4Y2VwdCBvbiBTTTEuIFRoaXMgcmVtb3ZlcyB0aGUgaXNv
bGF0aW9uIG9mIHRoZSBIRVZDIGNvcmUgKDB4YzAwKQp3aGlsZSB0aGF0IGNvcmUgaGFzIG5vIHBv
d2VyLgoKT24gYW4gWDk2IE1pbmkgKEFtbG9naWMgUzkwNVcpLCBzdGFydGluZyBhIFZQOSB2aWRl
byBhZnRlciBhIEguMjY0IG9uZSB0aGVuCmZyZWV6ZXMgdGhlIHdob2xlIGJvYXJkOiBubyBvb3Bz
LCBubyBuZXR3b3JrIGFuZCBubyBhdXRvbWF0aWMgcmVib290LgoKT25seSB0b3VjaCB0aGUgdHdv
IGJpdHMgb2YgVkRFQ18xLgoKVGhlIGFuYWx5c2lzLCB0aGUgcGF0Y2ggYW5kIHRoaXMgdGV4dCB3
ZXJlIHdyaXR0ZW4gd2l0aCBhbiBBSSBhc3Npc3RhbnQKKENsYXVkZSBDb2RlKS4KCkZpeGVzOiAz
ZTdmNTFiZDk2MDcgKCJtZWRpYTogbWVzb246IGFkZCB2NGwyIG0ybSB2aWRlbyBkZWNvZGVyIGRy
aXZlciIpClNpZ25lZC1vZmYtYnk6IFN0w6lwaGFuZSBBTkNFTE9UIDxzYW5jZWxvdDg4QGdtYWls
LmNvbT4KLS0tCiBkcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjXzEuYyB8IDcg
KysrKystLQogMSBmaWxlIGNoYW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjXzEuYyBi
L2RyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWNfMS5jCmluZGV4IGE2NWNiNDk1
OS4uMmE2MWFlODBhIDEwMDY0NAotLS0gYS9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRl
Yy92ZGVjXzEuYworKysgYi9kcml2ZXJzL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjXzEu
YwpAQCAtMTksNiArMTksNyBAQAogI2RlZmluZSBBT19SVElfR0VOX1BXUl9JU08wCTB4ZWMKIAkj
ZGVmaW5lIEdFTl9QV1JfVkRFQ18xIChCSVQoMykgfCBCSVQoMikpCiAJI2RlZmluZSBHRU5fUFdS
X1ZERUNfMV9TTTEgKEJJVCgxKSkKKwkjZGVmaW5lIEdFTl9JU09fVkRFQ18xIChCSVQoNykgfCBC
SVQoNikpCiAKICNkZWZpbmUgTUNfU0laRQkJCSg0MDk2ICogNCkKIApAQCAtMTQ3LDcgKzE0OCw4
IEBAIHN0YXRpYyB2b2lkIF9fdmRlY18xX3N0b3Aoc3RydWN0IGFtdmRlY19zZXNzaW9uICpzZXNz
KQogCQlyZWdtYXBfdXBkYXRlX2JpdHMoY29yZS0+cmVnbWFwX2FvLCBBT19SVElfR0VOX1BXUl9J
U08wLAogCQkJCSAgIEdFTl9QV1JfVkRFQ18xX1NNMSwgR0VOX1BXUl9WREVDXzFfU00xKTsKIAll
bHNlCi0JCXJlZ21hcF93cml0ZShjb3JlLT5yZWdtYXBfYW8sIEFPX1JUSV9HRU5fUFdSX0lTTzAs
IDB4YzApOworCQlyZWdtYXBfdXBkYXRlX2JpdHMoY29yZS0+cmVnbWFwX2FvLCBBT19SVElfR0VO
X1BXUl9JU08wLAorCQkJCSAgIEdFTl9JU09fVkRFQ18xLCBHRU5fSVNPX1ZERUNfMSk7CiAJLyog
cG93ZXIgb2ZmIHZkZWMxIG1lbW9yaWVzICovCiAJYW12ZGVjX3dyaXRlX2Rvcyhjb3JlLCBET1Nf
TUVNX1BEX1ZERUMsIDB4ZmZmZmZmZmYpOwogCS8qIHBvd2VyIG9mZiB2ZGVjMSAqLwpAQCAtMjA3
LDcgKzIwOSw4IEBAIHN0YXRpYyBpbnQgdmRlY18xX3N0YXJ0KHN0cnVjdCBhbXZkZWNfc2Vzc2lv
biAqc2VzcykKIAkJcmVnbWFwX3VwZGF0ZV9iaXRzKGNvcmUtPnJlZ21hcF9hbywgQU9fUlRJX0dF
Tl9QV1JfSVNPMCwKIAkJCQkgICBHRU5fUFdSX1ZERUNfMV9TTTEsIDApOwogCWVsc2UKLQkJcmVn
bWFwX3dyaXRlKGNvcmUtPnJlZ21hcF9hbywgQU9fUlRJX0dFTl9QV1JfSVNPMCwgMCk7CisJCXJl
Z21hcF91cGRhdGVfYml0cyhjb3JlLT5yZWdtYXBfYW8sIEFPX1JUSV9HRU5fUFdSX0lTTzAsCisJ
CQkJICAgR0VOX0lTT19WREVDXzEsIDApOwogCS8qIFJlc2V0IERPUyB0b3AgcmVnaXN0ZXJzICov
CiAJYW12ZGVjX3dyaXRlX2Rvcyhjb3JlLCBET1NfVkRFQ19NQ1JDQ19TVEFMTF9DVFJMLCAwKTsK
IAotLSAKMi40My4wCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dpY0BsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGlu
dXgtYW1sb2dpYwo=
