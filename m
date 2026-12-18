Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29BF2606A32D
	for <linux-amlogic@archiver.kernel.org>; Fri, 18 Dec 2026 14:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCBHPmFy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=zlFuWIqC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:Reply-To:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:References:Cc:To:Subject:
	From:MIME-Version:Date:Message-ID:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8UBMz4ZD1DPk7KYy4qG1v6lKZe9bH9TonpAzA0qmklg=; b=BCBHPmFyifH4+cS3fjVp+jsBql
	xiCSl2sH1AFRMXAJCQjrTE8lf+SQZvULG2BS6FE+5h205+zWLQHr4cM/PLJ3C7nqRNS2UjLi34ifY
	y5VnJFSOFsJzio3V/bdy2hzBkdzAtgGzsW5KnToMc4FW7VZvn8V8Cm/sDOfQ4suNkiYF5jQ/bcqgt
	KTGPwRcf9jmeA3fpk6lA5ei+ZJtz0ziPM8zYkySFBt5+cmvFAXvLCNAi264LfugNV5Hi3II0T5bdn
	mJE88JRDPxoBEgzp78XCCf+3Ytp7VyvoPd5oaRSj2Cww/txsBHM0QocQ9eXhMVAhwEiugMW7ZQU2Q
	5t0OdBiQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYfQ-00000002kSh-3Xxx;
	Fri, 18 Dec 2026 14:10:40 +0000
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeYfM-00000002kQq-0q89
	for linux-amlogic@lists.infradead.org;
	Fri, 18 Dec 2026 14:10:39 +0000
Received: by mail-wr1-x42d.google.com with SMTP id ffacd0b85a97d-4ebc89fc808so1349158f8f.3
        for <linux-amlogic@lists.infradead.org>; Fri, 18 Dec 2026 06:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603033; x=1798207833; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
        b=zlFuWIqCTHTz3uz7UvfMyN9UkxeQfhRMxbV4WD2RUCs3OPbvm2lwFDxf2IPOnqM4Ws
         0FbWai0hf4XESjbCz6UBEppolxB1TLVjslAaj/m5EzL6pzN9YzHRUDrHE3GIJOzKv6LO
         ecG7xf6RvZ6EAweAn/Jz0EiGB3GrV8ZM5T5Q+xpfPUfyNaJ+nfjZFpAQ8h01u+w2n+Le
         th4wqLRbA/RiHFlKmkg3zav+uGzxaDvtGh0iVJeZA5I31P56+vIlek9VDSv9WnpFjwPD
         79sGZDK3/Z9DavLiqXFcXonvVqvVv4P57WLdSsCoAXidiVrx2K5GmsyBp3Zcwz5oNY/C
         cRHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603033; x=1798207833;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :autocrypt:content-language:references:cc:to:subject:reply-to:from
         :user-agent:mime-version:date:message-id:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s52XaDH9KCBfFS8kOPLc5LlbqUYQqCeC7UzuYyxDWa0=;
        b=juo4zxjvqfAZ1gtKHJ4iVWm08Ch/6yXcCxE6EbgCKNzIG+1TWlHwUYK+8FVf2s5uBa
         iGTej230Yktqztd4tpzdZOgsQZA1gjfAh89peLRkkkGjzN8S1IbGH9MHGjwxPLG2AJOz
         zmvtCGj6PP8EVQSVBnpQSuGoB2vkPSSyAhCszHDOu1M23SNBUEIzXp91PQsrHk8xMcFs
         Mz3eAN9xgg6zmtN3IDn3oTrawMFXHTPSkBCqjWRrAUUCD9pKfA10dDxvavdLomisDIln
         dWbE2FrgcMAoDxAjtD1DPdJhkOFx07raSNB7ExLpth7z1GUMrPfwkC8p20+rk45HKxqS
         xqMw==
X-Forwarded-Encrypted: i=1; AL+hErHoiks16GfcuPCBjptB2cdJj9bMx038aEyw3tJ3AUzvUHtfs5rym4KukhaxFCthB4//vJm+HyRwUsrZmRku@lists.infradead.org
X-Gm-Message-State: AB4q+uGut/hl2ANObVws66XS2vR5aozfCJV5Uh9JB8AxBdJ8KQWlPMIe
	fprISYhud3aneP8ucq9zgIevx/p0fsBAndWV5BRaW0jy4b3abEyJzjUXQ31TTAg+QF4=
X-Gm-Gg: AZFdTZecp67qyjrfa+zO4W4kvdgzJ3/t6IOhPvPl0O1x2e2nLKiJH9YHzvKTyC8hCP+
	rozS9CQkIPF+CgN7uJoO7jyOJAiEbn1ZF0FbGfqAxolsH81M90vbDCWUxgOQuI66BUspzZBPphI
	ZIolL9CeIXFNVqvWWAU+lcdZnsMIu9vvfvIa/DclUfTMUSbFlzjx4XgVX4spanfZxgq2eNDpi7d
	TKtn911gxdqnRs7YJqTBmWb5cdSv+Uo5mVGS4J5DwtlJ5dUU+WIRIWkS3Tm7lvEWgg7ZmUlhOWk
	RpkN6Oxndu/GXg8N5myd01g9HQUWKNuPhhrWhzhn/jpoF5wy5H086YQNBa1ZZD6DtVmPwaVBr3G
	F8BychoUWuO8p/xc6PlnBjEAF3X44HappFR+VPdi7Nhb/Jc7fudZXmmTK8CwT1G6Ty3/1QSN2CE
	3L0SzxMtt1m/wyKCF6WczsFix36q8SWdBhPNCXLHkwKycl1I/ypYZMegJ8qhpFY0VHHSlhELNz4
	fP8J5wH1TE4V7mkfLHN4cEhPufWu5pcGcSaPySvRW+95U6Wma3ezyCHXWpaniBTL0NxlJrwGQDs
	08yZ5cg2JbbhWaLPJpZkTVNPJLIGHJwsc47pRmFyAGQbsE0ZaLSJuRM7CLhfB+laVg0/CpLVYRt
	/bxe74djQ9Qrz3ntxdQRbrhgg2MdRVclZTsavK3Pud1saujFO/P0=
X-Received: by 2002:a05:6000:3109:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4ec205e7a68mr9668155f8f.49.1797603032287;
        Fri, 18 Dec 2026 06:10:32 -0800 (PST)
Received: from ?IPV6:2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1? ([2a01:e0a:106d:1080:ba2d:4c5d:62ea:38e1])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb639015a1sm15017159f8f.25.2026.12.18.06.10.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:10:31 -0800 (PST)
Message-ID: <0827917d-8b5f-499a-bed5-4858efbeeec2@linaro.org>
Date: Fri, 18 Dec 2026 15:10:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH 0/5] drm/meson: Add RDMA channel support
To: Ao Xu <ao.xu@amlogic.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Kevin Hilman <khilman@baylibre.com>,
 Jerome Brunet <jbrunet@baylibre.com>,
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20261218-meson-rdma-v1-0-274311e2dcf7@amlogic.com>
 <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
Content-Language: en-US, fr
Autocrypt: addr=neil.armstrong@linaro.org; keydata=
 xsBNBE1ZBs8BCAD78xVLsXPwV/2qQx2FaO/7mhWL0Qodw8UcQJnkrWmgTFRobtTWxuRx8WWP
 GTjuhvbleoQ5Cxjr+v+1ARGCH46MxFP5DwauzPekwJUD5QKZlaw/bURTLmS2id5wWi3lqVH4
 BVF2WzvGyyeV1o4RTCYDnZ9VLLylJ9bneEaIs/7cjCEbipGGFlfIML3sfqnIvMAxIMZrvcl9
 qPV2k+KQ7q+aXavU5W+yLNn7QtXUB530Zlk/d2ETgzQ5FLYYnUDAaRl+8JUTjc0CNOTpCeik
 80TZcE6f8M76Xa6yU8VcNko94Ck7iB4vj70q76P/J7kt98hklrr85/3NU3oti3nrIHmHABEB
 AAHNKk5laWwgQXJtc3Ryb25nIDxuZWlsLmFybXN0cm9uZ0BsaW5hcm8ub3JnPsLAkQQTAQoA
 OwIbIwULCQgHAwUVCgkICwUWAgMBAAIeAQIXgBYhBInsPQWERiF0UPIoSBaat7Gkz/iuBQJk
 Q5wSAhkBAAoJEBaat7Gkz/iuyhMIANiD94qDtUTJRfEW6GwXmtKWwl/mvqQtaTtZID2dos04
 YqBbshiJbejgVJjy+HODcNUIKBB3PSLaln4ltdsV73SBcwUNdzebfKspAQunCM22Mn6FBIxQ
 GizsMLcP/0FX4en9NaKGfK6ZdKK6kN1GR9YffMJd2P08EO8mHowmSRe/ExAODhAs9W7XXExw
 UNCY4pVJyRPpEhv373vvff60bHxc1k/FF9WaPscMt7hlkbFLUs85kHtQAmr8pV5Hy9ezsSRa
 GzJmiVclkPc2BY592IGBXRDQ38urXeM4nfhhvqA50b/nAEXc6FzqgXqDkEIwR66/Gbp0t3+r
 yQzpKRyQif3OwE0ETVkGzwEIALyKDN/OGURaHBVzwjgYq+ZtifvekdrSNl8TIDH8g1xicBYp
 QTbPn6bbSZbdvfeQPNCcD4/EhXZuhQXMcoJsQQQnO4vwVULmPGgtGf8PVc7dxKOeta+qUh6+
 SRh3vIcAUFHDT3f/Zdspz+e2E0hPV2hiSvICLk11qO6cyJE13zeNFoeY3ggrKY+IzbFomIZY
 4yG6xI99NIPEVE9lNBXBKIlewIyVlkOaYvJWSV+p5gdJXOvScNN1epm5YHmf9aE2ZjnqZGoM
 Mtsyw18YoX9BqMFInxqYQQ3j/HpVgTSvmo5ea5qQDDUaCsaTf8UeDcwYOtgI8iL4oHcsGtUX
 oUk33HEAEQEAAcLAXwQYAQIACQUCTVkGzwIbDAAKCRAWmrexpM/4rrXiB/sGbkQ6itMrAIfn
 M7IbRuiSZS1unlySUVYu3SD6YBYnNi3G5EpbwfBNuT3H8//rVvtOFK4OD8cRYkxXRQmTvqa3
 3eDIHu/zr1HMKErm+2SD6PO9umRef8V82o2oaCLvf4WeIssFjwB0b6a12opuRP7yo3E3gTCS
 KmbUuLv1CtxKQF+fUV1cVaTPMyT25Od+RC1K+iOR0F54oUJvJeq7fUzbn/KdlhA8XPGzwGRy
 4zcsPWvwnXgfe5tk680fEKZVwOZKIEuJC3v+/yZpQzDvGYJvbyix0lHnrCzq43WefRHI5XTT
 QbM0WUIBIcGmq38+OgUsMYu4NzLu7uZFAcmp6h8g
Organization: Linaro
In-Reply-To: <1aac87a1-3852-4f86-8a7c-73d0ce66bc84@amlogic.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_061036_282288_33488346 
X-CRM114-Status: GOOD (  13.95  )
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
Reply-To: Neil Armstrong <neil.armstrong@linaro.org>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGksCgpPbiAxMi8xOC8yNiAxMzo0MSwgQW8gWHUgd3JvdGU6Cj4gU29ycnksIHBsZWFzZSBpZ25v
cmUgdGhpcyBwYXRjaCBzZXJpZXMuIFRoZSBzdWJzZXF1ZW50IFJETUEgYW5kIFZQVSBwaXBlbGlu
ZSByZWZhY3RvcmluZyB3aWxsIGJlIGNvbWJpbmVkIGludG8gYSBzaW5nbGUgcGF0Y2ggc2VyaWVz
LgoKSSBkaWQgYSBxdWljayByZXZpZXcsIGFuZCB3aHkgdGhlIGN1cnJlbnQgUkRNQSBjb2RlIGlz
IGNvbXBsZXRlbHkgaWdub3JlZC4KClBsZWFzZSB0YWtlIGluIGFjY291bnQgdGhlIGN1cnJlbnQg
UkRBTSBjb2RlIHVzaW5nIGNoYW5uZWwxIHRvIHdyaXRlIHRoZSBPU0QKYWZiYyBvbiBvbiBHMTJz
IHdpdGggdGhlIE1hbGkgQUZCQyBJUCBibG9jay4KClNvIGlmIHlvdSBpbnRyb2R1Y2UgYW4gZXh0
ZW5kZWQgUkRNQSBzdXBwb3J0LCB3aGljaCBpcyBncmVhdCwgYWxzbyBtb3ZlIHRoZQpjdXJyZW50
IHVzZSB0byB1c2UgdGhlIG5ldyBSRE1BIGltcGxlbWVudGF0aW9uLgoKTmVpbAoKPiAKPiDlnKgg
MjAyNi8xMi8xOCAxNjowOSwgQW8gWHUgdmlhIEI0IFJlbGF5IOWGmemBkzoKPj4gWyBFWFRFUk5B
TCBFTUFJTCBdCj4+Cj4+IEhpIGFsbCwKPj4KPj4gVGhpcyBzZXJpZXMgYWRkcyBSRE1BIChSZWdp
c3RlciBETUEpIGNoYW5uZWwgbWFuYWdlbWVudCBzdXBwb3J0IGZvciB0aGUKPj4gQW1sb2dpYyBN
ZXNvbiBWUFUgZHJpdmVyLCBhbG9uZyB3aXRoIHRoZSBuZWNlc3NhcnkgZGV2aWNlIHRyZWUgYmlu
ZGluZ3MKPj4gYW5kIERUUyB1cGRhdGVzLgo+Pgo+PiBUaGUgQW1sb2dpYyBWUFUgZW1iZWRzIGEg
UmVnaXN0ZXIgRE1BIGVuZ2luZSB0aGF0IGNhbiByZXBsYXkgcmVnaXN0ZXIKPj4gd3JpdGVzIG9u
IFZTWU5DIGV2ZW50cy4gT24gR1ggYW5kIEcxMiBTb0NzLCB0aGUgUkRNQSBjb21wbGV0aW9uIGlu
dGVycnVwdAo+PiBpcyBhIHNlcGFyYXRlIEdJQyBTUEkgKFNQSSA4OSkgaW4gYWRkaXRpb24gdG8g
dGhlIGV4aXN0aW5nIFZFTkMgVlNZTkMKPj4gaW50ZXJydXB0IChTUEkgMykuIFRoZSBjdXJyZW50
IGJpbmRpbmcgcmVzdHJpY3RzIHRoZSBWUFUgbm9kZSB0byBhIHNpbmdsZQo+PiBpbnRlcnJ1cHQs
IGFuZCB0aGUgZHJpdmVyIGhhcyBubyBpbmZyYXN0cnVjdHVyZSB0byBtYW5hZ2UgUkRNQSBjaGFu
bmVscy4KPj4KPj4gU2lnbmVkLW9mZi1ieTogQW8gWHUgPGFvLnh1QGFtbG9naWMuY29tPgo+PiAt
LS0KPj4gQW8gWHUgKDUpOgo+PiDCoMKgwqDCoMKgwqAgZHQtYmluZGluZ3M6IGRpc3BsYXk6IG1l
c29uLXZwdTogYWxsb3cgUkRNQSBpbnRlcnJ1cHQKPj4gwqDCoMKgwqDCoMKgIGRybS9tZXNvbjog
QWRkIFJETUEgY2hhbm5lbCBtYW5hZ2VtZW50Cj4+IMKgwqDCoMKgwqDCoCBkcm0vbWVzb246IEFk
ZCBSRE1BIHJlZ2lzdGVyIGJ1ZmZlciBtYW5hZ2VtZW50Cj4+IMKgwqDCoMKgwqDCoCBkcm0vbWVz
b246IEFkZCBSRE1BIGNoYW5uZWwgaGFyZHdhcmUgY29uZmlndXJhdGlvbgo+PiDCoMKgwqDCoMKg
wqAgYXJtNjQ6IGR0czogYW1sb2dpYzogYWRkIFJETUEgaW50ZXJydXB0IHRvIFZQVSBub2Rlcwo+
Pgo+PiDCoCAuLi4vYmluZGluZ3MvZGlzcGxheS9hbWxvZ2ljLG1lc29uLXZwdS55YW1swqDCoMKg
wqDCoMKgwqAgfMKgIDExICstCj4+IMKgIGFyY2gvYXJtNjQvYm9vdC9kdHMvYW1sb2dpYy9tZXNv
bi1nMTItY29tbW9uLmR0c2nCoCB8wqDCoCA0ICstCj4+IMKgIGFyY2gvYXJtNjQvYm9vdC9kdHMv
YW1sb2dpYy9tZXNvbi1neC5kdHNpwqDCoMKgwqDCoMKgwqDCoMKgIHzCoMKgIDQgKy0KPj4gwqAg
ZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX2Rydi5owqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCB8wqDCoCAyICsKPj4gwqAgZHJpdmVycy9ncHUvZHJtL21lc29uL21lc29uX3Jk
bWEuY8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHwgNjAxICsrKysrKysrKysrKysr
KysrKysrKwo+PiDCoCBkcml2ZXJzL2dwdS9kcm0vbWVzb24vbWVzb25fcmRtYS5owqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDM0ICstCj4+IMKgIDYgZmlsZXMgY2hhbmdlZCwg
NjUyIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCj4+IC0tLQo+PiBiYXNlLWNvbW1pdDog
NGVjNmJjODBjY2UxNTM0ZmUwMmFkMTBmMDMxYTQ3OTUyYjdhZmZhNwo+PiBjaGFuZ2UtaWQ6IDIw
MjYxMjE4LW1lc29uLXJkbWEtZjEyMTMxY2UzNWIxCj4+Cj4+IEJlc3QgcmVnYXJkcywKPj4gLS0g
Cj4+IEFvIFh1IDxhby54dUBhbWxvZ2ljLmNvbT4KPj4KPj4KCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAps
aW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
