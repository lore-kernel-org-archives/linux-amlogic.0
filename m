Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4200606A31F
	for <linux-amlogic@archiver.kernel.org>; Fri,  1 Jan 2027 17:48:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z45mCJIJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=likuMq/2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Cc:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=cg8kdH3qM0LEY3zEZXn2orRWirfp2qEc9RboH9qrkEA=; b=Z45mCJIJlBVC6sNitovhOyfcdH
	F/ohr73Vy6kEn4MvuKHZpJy/qXhfhUOx45rGlHuKRkHAXQ2jtAEbxUpbNJ0G+wBkPESk107ZvB3AS
	e0/TJ2j1DXhFJOlmoxTmUhgJ52z/2FTdKIiO+r92Lf6JDakaZTysJ/eDBbuXhDFAYfJt04pOTCVcE
	4pJzhfSqfCRqQFrB4e389cYi0Mxe7u9K+kYbLhusqji0lFMdsedJw56pSA4CPeZP85yPP3xFtOP8Z
	MtBdFwWDwUWbz0nEfZ3fG4amygMxpy+JNnV8cN9qfxMCsT2SfK8kOYu0IlQLWICnuC+8u7R6YGH58
	nq9tZPCQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgkN-00000001k86-03yA;
	Fri, 01 Jan 2027 17:48:59 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjgjL-00000001jV1-3DrH
	for linux-amlogic@lists.infradead.org;
	Fri, 01 Jan 2027 17:48:22 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bdd71a0288so59296975e9.1
        for <linux-amlogic@lists.infradead.org>; Fri, 01 Jan 2027 09:47:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798825648; x=1799430448; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=likuMq/2X/iv1vRrs8WpkiXtsvdKijCVSXLX/zHLYPcjPvaG8+M+jWR7+xEM3W/Sxe
         K2HuLpW153vIF76581k5Vho2lYEOoPmv546gb9E0Kt4Y34icLNgJFLgdu4WYIdwYS1Xd
         cAEmRwgB7eDEf3znnN4YxhVgyK6IbntUtWzyRCitmO11NB0DYWmjmii2sMFcW0f0Ks+6
         bz/7VYlTULtGERy9You6Kr//o8r3dcBr166Zd+LcSRJzj9WAmgFn4iJcq4dybvf/i59o
         Vfn2mBHfsypMTSa09sxu2gr8+PXIDon+3FIDL24MfoygyTWaTV+ZQJOtbS8uLt/JxKjY
         cLDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798825648; x=1799430448;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tubK8ZqBQSKLenYmAvePjOLvod5n38SYLFKgeOyi/0k=;
        b=KQ00+Tuyhb56F/NrOtAj1E4xRlGI2SLYp/4hVHBYeHpZgeoP9gBxR1IEU0tfhNIlk2
         uKVmUz56XH167gj9IGogKneauaQYAALN80TvlZjLW2NeNWCkNRe/Mf3XBiIbwHS2PdHZ
         OjZ0YWEDjqW3my4l8Wr580HdCPWFmxTt6hcDaf3GADji8WLDVGB0q37vn8dpezyc5WhZ
         Z2LhEB3AawgS327W/xdeAI+ebIP5Uoekq+pmAPuux/7yeCtvLqkfWIcCihsCfPV5PCtH
         oJhhGd56zeBLxvCGN0Ejd6u8bfADfw/pfLjzjkYZl2VibcJN9RmICp/8AtTVnvaits2l
         O0Dg==
X-Forwarded-Encrypted: i=1; AL+hErF1e/cffbn9EGBOFfynsSySvM0n8R7XypbbsWclMZ++cQOyPKpb0rW9VXKkqs4jz96eE2bGaJVr+EUeVBEU@lists.infradead.org
X-Gm-Message-State: AB4q+uF7kyUbw8aCMmbELFYb8ELE7z2CwX8I/of9fkfbJGX2OxnERGk8
	w9FOCgFe5vuc5T2+9h+0DOgXKe50I8j4Bhu0fgj6xOHPOMENWqSskCFp
X-Gm-Gg: AZFdTZeJQQob99TsuvIcImieUdyUyCG3yzbraeNpzHRQlVUMzDWsJ7SWtR+mqyzdNKY
	4Zw1aPoJOLZchHfCfO4bLZ2+pzsnGN+I7dTTrsw0GTO7M8kPZYN1s0CZahj7EusA2cPxBu7tcjT
	NOLBnkr3PV0BAmPcTxFTLnAGx6YzkcF4JRrgzdwFrBGwD+q6bkiz3MaEWQrkMQIYNNHB8TFEiiF
	Igd/ITB7j5ZnFRxNBdouc4hUUyNi7Pbon7x4EKpxACIiIDMiRfN2XuyIoIZcjIfKgPu9EEpghQt
	+jDNd/zoLCxvJFqTAHUNrsNrBAtOeMHZJQNZMfQhema7vgPgxLYfHdSXEInd85wXETZ15Y7JBxm
	mqOs+EjlyzTsddR8mPxPCJec4U9Ahf8/8EZF4b6vUwjLjT9XE1QOIs7ouMtYmMt0a37GmKBbwRK
	ex/8aRV77r+tfl1SP2r8muEBa/KAW2G0BXSd0n9PcNx1/nyPxZqgaq95YiNU+IdfPUkm091y0Zz
	NHXXd3GJmqjtBIxgB5u3ShkhMb9djLLpwOCUZXqe6eVhLotarI3KcwIvpSJH+tSuvy1SIV4pz2i
	29vrlaC+FnP1J8sgpzli+u7BCjw5060SszSWdP/LydDfG0zooraR6cx3u3ZViQgS2Wetw6WJ/6P
	Pxmypq6Zbe42mgPeQzKo4
X-Received: by 2002:a05:600c:840f:b0:4bd:ca48:ad9c with SMTP id 5b1f17b1804b1-4bdcf85bademr530177785e9.1.1798825647467;
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm945066925e9.1.2027.01.01.09.47.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 09:47:27 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: linux-media@vger.kernel.org
Subject: [PATCH 00/10] media: meson: vdec: vp9: fix hidden frames, stalls and lost pictures
Date: Fri,  1 Jan 2027 18:46:49 +0100
Message-ID: <20270101174659.883-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20270101_094805_739078_F9CD2672 
X-CRM114-Status: GOOD (  16.46  )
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpUaGlzIHNlcmllcyBmaXhlcyBWUDkgZGVjb2Rpbmcgb24gYW4gWDk2IE1pbmkgKEFtbG9n
aWMgUzkwNVcsIEdYTCkuIFN0cmVhbXMKd2l0aCBoaWRkZW4gZnJhbWVzIGFyZSBkZWNvZGVkIHdy
b25nLCBmcmVlemUgdGhlIHBsYXllciwgb3Igc3RhbGwgdGhlIGRlY29kZXIuClBhdGNoZXMgMSBh
bmQgMyBhcmUgbm90IG9ubHkgZm9yIFZQOTogcGF0Y2ggMSBhdm9pZHMgYSBmcmVlemUgb2YgdGhl
IHdob2xlCmJvYXJkLCBwYXRjaCAzIGEgc3RhbGwgYXQgdGhlIHN0YXJ0IG9mIGEgdmlkZW8uCgpJ
dCBhcHBsaWVzIG9uIHRvcCBvZiB0d28gcGF0Y2hlcyB0aGF0IGFyZSBhbHJlYWR5IG9uIHRoZSBs
aXN0OgotICJ2cDk6IGZpeCBOVUxMIGRlcmVmZXJlbmNlIG9mIHByZXZfZnJhbWUiCiAgaHR0cHM6
Ly9sb3JlLmtlcm5lbC5vcmcvbGludXgtbWVkaWEvMjAyNjEyMzExNjI1MjAuNDg3My0xLXNhbmNl
bG90ODhAZ21haWwuY29tLwotIERvcnVrIFRhbiBPenR1cmsncyAiZml4IHVzZS1hZnRlci1mcmVl
IG9mIGluLXVzZSBmcmFtZXMgaW4KICBjb2RlY192cDlfcm1fbm9zaG93X2ZyYW1lKCkiIHYyLiBQ
YXRjaCA0IGZpeGVzIHRoZSBzdGFsbCBJIHJlcG9ydGVkIHdpdGggaXQuCiAgaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvbGludXgtbWVkaWEvMjAyNjA2MjcwNjM5MDUuNzkzNjMtMS1kb3J1a0Awc2Vj
LmFpLwoKUGF0Y2ggMTAgd29ya3MgYXJvdW5kIHRoZSBmaXJtd2FyZSwgYW5kIGFsc28gYW5zd2Vy
cyBteSBtYWlsIG9mIEphbnVhcnkgMXN0Ogp0aGUgbG9zdCBwaWN0dXJlcyBjYW1lIHJpZ2h0IGFm
dGVyIHNob3dfZXhpc3RpbmdfZnJhbWUgcGFja2V0cy4gSSBkbyBub3Qga25vdwp3aHkgdGhlIGZp
cm13YXJlIG1pc3NlcyB0aGUgaGVhZGVyIHRoYXQgZm9sbG93cyB0aGVtLgoKVGVzdHM6IEkgYnVp
bHQgdGhlIG1lc29uLXZkZWMgZHJpdmVyIG9mIGY2OTAzNWM4MWQ3NCB3aXRoIHRoaXMgc2VyaWVz
IGFuZCB0aGUKdHdvIHBhdGNoZXMgYWJvdmUgZm9yIGEgNi4xMi4xMjIga2VybmVsLCBhbmQgcmFu
IGl0IG9uIHRoZSBib3guIEl0IHdhcyBvbmx5CmNvbXBpbGVkLCBub3QgcnVuLCBvbiBhIG1haW5s
aW5lIGtlcm5lbC4gRGVjb2RlZCB3aXRoIGZmbXBlZyBhbmQKKl92NGwybTJtLCBldmVyeSBwaWN0
dXJlIGNvbXBhcmVkIHdpdGggdGhlIHNvZnR3YXJlIGRlY29kZXI6CgotIFZQOSA3MjBwLCA2MDAg
cGljdHVyZXMsIDI3OSBzaG93X2V4aXN0aW5nX2ZyYW1lOiAxNCBydW5zIG9mIDE0IGJpdC1leGFj
dDsKLSBWUDkgMTA4MHAsIFZQOSB3aXRoIGhpZGRlbiBmcmFtZXMsIFZQOSBjdXQgc28gdGhhdCBp
dCBzdGFydHMgd2l0aG91dCBhIGtleQogIGZyYW1lLCBILjI2NCAxMDgwcDogYml0LWV4YWN0Owot
IEguMjY0IHRoZW4gVlA5OiAxMiB0aW1lcyB3aXRob3V0IGEgZnJlZXplLiBXaXRob3V0IHBhdGNo
IDEsIHRoZSBib2FyZCBmcm96ZQogIGJvdGggdGltZXMgdGhhdCBWUDkgY2FtZSByaWdodCBhZnRl
ciBILjI2NC4KCldpdGhvdXQgcGF0Y2ggMTAsIHRoZSBzYW1lIGZpeGVzIGluIG15IDYuMTIgZHJp
dmVyLCB3aGljaCBoYXMgb3RoZXIgbG9jYWwKcGF0Y2hlcywgZ2F2ZSA1IHdyb25nIHJ1bnMgb2Yg
NiBvbiB0aGUgZmlyc3QgY2xpcC4KCk5vdCB0ZXN0ZWQ6IHJlc29sdXRpb24gY2hhbmdlcyBpbnNp
ZGUgYSBzdHJlYW0sIDEwLWJpdCwgb3RoZXIgU29DcywgYW5kIHRoaXMKZXhhY3Qgc2VyaWVzIGlu
IGEgcGxheWVyLgoKS25vd24gbGltaXRzOgotIGEgZnJhbWUgdGhhdCB3YXMgYWxyZWFkeSBvdXRw
dXQgaXMgbm90IHNob3duIGEgc2Vjb25kIHRpbWU6IGEgY2xpcCBtYWRlIG9mCiAgcmVwZWF0ZWQg
ZnJhbWVzIGdpdmVzIDIwMCBwaWN0dXJlcyBvZiAyMDg7Ci0gYSBzaG93X2V4aXN0aW5nX2ZyYW1l
IGluc2lkZSBhIGxhcmdlciBwYWNrZXQgc3RpbGwgZ29lcyB0byB0aGUgZmlybXdhcmU7Ci0gYXQg
dGhlIGVuZCBvZiB0aGUgc3RyZWFtLCBhIHBhdXNlIG9mIG1vcmUgdGhhbiA1MCBtcyB3aGlsZSB0
aGUgZGVjb2RlciB3YWl0cwogIGZvciBhIENBUFRVUkUgYnVmZmVyIGlzIHRha2VuIGZvciB0aGUg
ZW5kLgoKVGhlIGFuYWx5c2lzLCB0aGUgcGF0Y2hlcyBhbmQgdGhpcyB0ZXh0IHdlcmUgbWFkZSB3
aXRoIGFuIEFJIGFzc2lzdGFudAooQ2xhdWRlIENvZGUpLgoKU3TDqXBoYW5lCgpTdMOpcGhhbmUg
QU5DRUxPVCAoMTApOgogIG1lZGlhOiBtZXNvbjogdmRlYzogZG8gbm90IGNsZWFyIHRoZSBpc29s
YXRpb24gb2YgdGhlIEhFVkMgY29yZQogIG1lZGlhOiBtZXNvbjogdmRlYzogdnA5OiBkbyBub3Qg
ZGVhZGxvY2sgd2hlbiB0aGUgYnVmZmVycyBhbHJlYWR5IGZpdAogIG1lZGlhOiBtZXNvbjogdmRl
YzogcmVzdW1lIGlmIHRoZSBDQVBUVVJFIGJ1ZmZlcnMgYWxyZWFkeSBmaXQKICBtZWRpYTogbWVz
b246IHZkZWM6IHZwOTogZ2l2ZSBiYWNrIGV2ZXJ5IHVudXNlZCBoaWRkZW4gZnJhbWUKICBtZWRp
YTogbWVzb246IHZkZWM6IHZwOTogaGFuZGxlIHNob3dfZXhpc3RpbmdfZnJhbWUKICBtZWRpYTog
bWVzb246IHZkZWM6IHZwOTogZG8gbm90IGxvb3Agb3ZlciB0aGUgYnVmZmVycyBpbiB1c2UKICBt
ZWRpYTogbWVzb246IHZkZWM6IHZwOTogd2FpdCBmb3IgYSBDQVBUVVJFIGJ1ZmZlcgogIG1lZGlh
OiBtZXNvbjogdmRlYzogdnA5OiB3YWl0IGZvciBhIGtleSBmcmFtZQogIG1lZGlhOiBtZXNvbjog
dmRlYzogdnA5OiBkZWNvZGUgdGhlIGxhc3QgcGljdHVyZSBjb21wbGV0ZWx5CiAgbWVkaWE6IG1l
c29uOiB2ZGVjOiB2cDk6IHNob3cgZXhpc3RpbmcgZnJhbWVzIHdpdGhvdXQgdGhlIGZpcm13YXJl
CgogZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvY29kZWNfdnA5LmMgIHwgMjI2ICsr
KysrKysrKysrKysrLS0tLQogZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvZXNwYXJz
ZXIuYyAgIHwgIDQwICsrKy0KIGRyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWMu
YyAgICAgICB8ICAyOSArKy0KIGRyaXZlcnMvc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWMu
aCAgICAgICB8ICAxMCArLQogZHJpdmVycy9zdGFnaW5nL21lZGlhL21lc29uL3ZkZWMvdmRlY18x
LmMgICAgIHwgICA3ICstCiAuLi4vc3RhZ2luZy9tZWRpYS9tZXNvbi92ZGVjL3ZkZWNfaGVscGVy
cy5jICAgfCAgNDEgKysrLQogLi4uL3N0YWdpbmcvbWVkaWEvbWVzb24vdmRlYy92ZGVjX2hlbHBl
cnMuaCAgIHwgIDE5ICstCiA3IGZpbGVzIGNoYW5nZWQsIDMwNyBpbnNlcnRpb25zKCspLCA2NSBk
ZWxldGlvbnMoLSkKCgpiYXNlLWNvbW1pdDogZjY5MDM1YzgxZDc0MzU3NDAxNTIyYjdlNDI3NWZh
NmQ3ZjQ4MmE4NQpwcmVyZXF1aXNpdGUtcGF0Y2gtaWQ6IDVhMTE3NzA5MjY2N2Q5NDU3ZTc5NDFk
YmE0NTNhZjIwN2E2ZDAyZTIKcHJlcmVxdWlzaXRlLXBhdGNoLWlkOiBmMjI5M2QyZmUzNjBkZGE4
ZjIyNjM0OTcxODc4YjhmNDU3NTc5ZWVhCi0tIAoyLjQzLjAKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAps
aW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
