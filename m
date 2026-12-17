Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E42606A682
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 11:37:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z0Y/KHXJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SNXZuPXO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IHnC4ZRX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tOMG8GGkAKUOQlhzB1umynRqSYVmFGQWwTIStSqLiXw=; b=z0Y/KHXJHt7DbcnsBUQJVcRhIV
	dGKKfjeIDLGds4BWPwfh8p4j6okQu2wUp29C7psHXs4SRFlexRIpnAEegNnXu4PiG3z9aPXnJYUGj
	qphUyGlTdnrGdEa73pLJJ7fTm5qBr9gpfRdAnJ+BlPiCkmhFA8PY6dEvbsDfOVvRG7nl1PnHc4VYu
	qhSxI7Q3eYMch+xYRkIUXU8Sc3oeTu8DcMAoS2DxGL46Oo9uXAa7eB2slFotDitRjS+sKHOdDtS2j
	VCJX5zq8DIs5oY4AURdw4hIQRP17wrqGWYRz6GvF97UWpgj8PTJpqP6tDMEFlDFTPcy03ra2uQoT0
	fmtEouFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9nS-0000000Gav1-28HS;
	Thu, 17 Dec 2026 11:37:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9nP-0000000GauC-0wGs
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 11:37:16 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQVNN392390
	for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 11:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=; b=SNXZuPXOzjXKYnit
	8Ze1J/c6hEWkhV16kUV+ce7wiZujG+lz6tg86zeosZzPCAJTDwOugzRx27aPkt1B
	Ps7eMrn6E1hsFvxJFZQ5QCpxDr/5p6tEm33lLOvHbAbRuYKfJI4jGFYHkBGbu2E4
	2CRIaIiVibWBHP6rvDqjKe4QOQZUpKIY9CbL/zeKLWqNMDvPRKu8bco4XJJtBbaN
	LRs/XlEJxOPbuccCD9lOh0Noyy0E/0bFArIzYdNB66vdRCFWa3NKmnl+FgSvk3UR
	WO8bix4MhG0hJoVCkSJwoFNrtsy0rCBwP99TkD48cLzNGIoEGZyvSvGaCmCe4QIj
	9F3Uow==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunr8k6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 11:37:14 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13c91257dso505481a12.1
        for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 03:37:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797507434; cv=none;
        d=google.com; s=arc-20260327;
        b=OdWyzewdAwBZQcby6jsAy1G6M/bHYf01hDoDvUK/9xFV2YjjsAvqIJd1l7ywsI5oaQ
         sRz4E6P/ZnQ/G0g3RPEQzJnqjVPhIVXR7XSWIye1YJdbZs35p1+Iqc4VcllUMSz6/CD8
         kl4lGMFvwlJmEd4GsiAuqMbNm88IF+eRm7iivx3sa1Bz7m3ebQUIwIzB4/goP0nVCn1p
         PLNwb2tdaNqgGuIVqAamrCx3dFOyTAsW3kf7c/BSvbj2nCZt6PxDiyI2jNh3zKMqy7NV
         vlr7gNGw8ciDhDLRbFy7xGheojAcDSm1hGGekC8m6zuO7D5X+xKLbeNWcAvVHWvN9d3e
         HIVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        fh=JID+3/qwy7D69YFOKnZUbZTdOOqytwoUi3jzIux0p4o=;
        b=FwyOGfRTHDSO1jszU7oY+CtcUBPBYkvQaVYJSVNqB5xzfmZYGgHEt3F2Pd0++xMgFG
         naaDrIyg094i8xJTaXppkF22Hi4g808w02JdkPw65UmH7oDAiMbh5NvCY3SNMBk+QaEd
         6PdobFOvPcBQxjl7m+GEys+Sp03Isbde6zK1WjLT4NVgH2PKG1WO2OopZ3RuQFE/Ms2J
         Y4VeqKwZODygPNjpXMhmwEZiyw0YsmWSTmDeoo2WcInlyzh+QhV9JxzYtMeZvOJ2MXXg
         1iEUhglW1YZAxyhoYqY23QtLgMNqOSxqJOw09Zg1RIQijI62eBatZfRYtXiXKoLyPaMd
         x8mQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797507434; x=1798112234; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        b=IHnC4ZRXKqfqVBHCGxrUx41ePgWsIw9cobFj5ygPWV5hB76dzwkEU5o2E+Jk5iQ0fE
         4Byw4IuhRwRzvokg0kGq1v40Gvh73FIIPpim3k7HQ/BXGynjEQUzuG8fSb8fVlEWFtQy
         EqG71e8+8/FFSDCSo1mf5E3S+D4oJ1ynCq7dZjw4yFnnqfkV33DMEU7C1hOPiTSYFeQz
         y7B+i7IuzWG1ShRRlLWsWH9myfJAq83GI//ODbI+o+HPqkYL/GJpMsCM6SO9oYFv90hO
         LoUpkYNEX5wAXgt5frxB56+RZklJXmKpgcjGAsPWFi/HHPs/uI6U7RN7zrIzHF7ybP6m
         vuBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797507434; x=1798112234;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=szLJUPZbaedVK3UzdC7X6bpnEx1VxgFhL8GMvUEw7BE=;
        b=EOczdcF1z2e3Wt/SBSErVFk5Pc0eJzoLXF5fTvKOxdKo4EDFgITKhtcWwwqDpZzE0V
         YzeGL2zIe9SnmCtufOEXlzts5ZzXgwKIm8vPaAKlkjVerKyl8tgCcMso2X5nfyq3tlNj
         iMBLM+sKF1hRCZ4+PDr73VeP60JmVA3ZYDu3dt/dnEHtTb+9mvqZFIo8eGmA6g7PSd+V
         71AB+Dz/Ko6tJyp5c/hnXBox6mnebsfgiNYhZDhNsQep/+68DJEF21C/VI4AeApr2XfT
         kTDCae6iqdxB3XSOyCYngDWleYk77sM3t8PDCv5WRVkX/AV5M0VtzOqLLWzKIT4Dtq1E
         RH3Q==
X-Forwarded-Encrypted: i=1; AL+hErFbpdkMCYjV8jZn9mYUA8XOlv2RS3yMK40AMK/XFQLyXZhTqoffLGrx10qexINbKnCWXOdoN2VU0O//7149@lists.infradead.org
X-Gm-Message-State: AB4q+uGIbwfVohJhsWJXIm97iZaQX6P0bIklCa5YbMcpY3K3yvaurvCC
	uygEwkYmVGa6hwuPLmQDOEYZ31bFbphHshKTNQoSijJH3re3HOT+JisCBTFZZ4iELUz0pNmLOht
	ggrI51aaTrSrE9Aqc0Kmyv2xReYN+WI2F1bF4zv081hRWoo3Q3gy26iKmqfzBHw2JRP1BAqHYzP
	9O+iF1cF84kSd//cImxbz7kAaLgl+PiAkrLm5iR0DSsaWXZI+s
X-Gm-Gg: AZFdTZdn0/EzViOirw232Oig2O7mUO0cpt7TG2Q42GCInR22CIX0zpSdzTSTn9o4lIA
	N3oGfzqn89e9zSkAD9tgzyiaQt8ZLgx80txI1BN0IU+4ENjCfZCL1sccvfGqF3R6u2LztA1NN6s
	C7qa0HDHi9I/neqgyf6G5d2rEmoGD6LBhhueTadl46LMCn0/w+gxmC8sHcjFdmXe9o4mDj
X-Received: by 2002:a05:6a20:a11e:b0:41d:d0db:93d5 with SMTP id adf61e73a8af0-429e8aa9dc9mr1732535637.26.1797507433963;
        Thu, 17 Dec 2026 03:37:13 -0800 (PST)
X-Received: by 2002:a05:6a20:a11e:b0:41d:d0db:93d5 with SMTP id
 adf61e73a8af0-429e8aa9dc9mr1732509637.26.1797507433467; Thu, 17 Dec 2026
 03:37:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
In-Reply-To: <20261203-vim3l-npu-pmdomain-v1-1-a84e7b2c567e@baylibre.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:37:01 +0100
X-Gm-Features: Aa3M54ou_wxxIwannwxF0Gjk6RlRHOGo7xVDGSoadUAa6q-SY3Vjed3FV33dchk
Message-ID: <CAPx+jO8zn6CEEgEaXxaQxLBCUNinoZrYXY+ZunQWcc49YinkTQ@mail.gmail.com>
Subject: Re: [PATCH] pmdomain: amlogic: meson-ee-pwrc: Power up all SM1 NNA memory
To: Daniel Drake <ddrake@baylibre.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX06fG0BisMCRw
 93y2N0LlTToWXvcxpR3Qr5QaUtfPeeTBCBrJaDhbRYv0cDiZQcKx+uGDdiwtazketFG2aG11sw2
 ZhqA1lJjN9raaE2L5y+3Qjhboouft/I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NiBTYWx0ZWRfX5JZnWf5ynJ9Z
 fQ/0H1FDshMWC/DYjdtYE0ZWEViEWs01zuuTcf+03JIEgomwMCU+VLNP5r410UefTHq1h7DscM3
 Ka0D86Z3taZ7xrUeSjErfs6XYAjpDer0Gz7yUUh4ybwkb2rx/V1WUByp7xE8K8EndUZ9do/N7Jy
 7DPhTzG1CSvFgOoKYa67JSmESZjKohQ7p4R1H3/CzbTJ+Ue2EBsxNrqZXb4GVpI3lmHes4FF8Es
 3bGLBCOV1/jM6szujn2scJnx2TjUkhWvjV8UJykQSdtSBSh+uFRP5HPgehLmXBqBf50Z6dvemUF
 u7YzWmJg+Zyw70r1a4zNdACKlqLaFYeAaQj1cc8Z2gArXG1TQwVWwo6i1U6dsgXS9QMYadbwTFY
 25Wn86X7i8n98cGhEn0Lge62dCclHejxztng2ZOqgTKTCL0fWNufEhRuUHiop4IhSNRusBUn99G
 26eBos86dvROO0Xk7HQ==
X-Proofpoint-GUID: X_JWmerBSZo6M_e7lG5vtXEDv5mQgoJ5
X-Proofpoint-ORIG-GUID: X_JWmerBSZo6M_e7lG5vtXEDv5mQgoJ5
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23c96a cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=NEAV23lmAAAA:8 a=IpJZQVW2AAAA:8
 a=XjRdsQIvNCU-o9djGD8A:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170046
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_033715_266921_B1EE53D5 
X-CRM114-Status: GOOD (  20.85  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMywgMjAyNiBhdCAxMDo0NuKAr1BNIERhbmllbCBEcmFrZSA8ZGRyYWtlQGJh
eWxpYnJlLmNvbT4gd3JvdGU6Cj4KPiBXaXRoIG9ubHkgdGhlIGxvd2VyIDggYml0cyBvZiB0aGUg
SEhJX05BTk9RX01FTV9QRCByZWdpc3RlcnMgYmVpbmcgdXNlZAo+IHRvIGNvbnRyb2wgTlBVIFNS
QU0gcG93ZXIsIG1vc3Qgb2YgdGhlIFNSQU0gd2FzIGxlZnQgcG93ZXJlZCBkb3duLCBhbmQKPiBq
b2JzIG9uIHRoZSBOUFUgd291bGQgbmV2ZXIgY29tcGxldGUuCj4KPiBBc3NpZ24gYWxsIDMyIGJp
dHMgaGVyZSwgbWF0Y2hpbmcgdGhlIGtoYWRhcy12aW1zLTUuMTUueSB2ZW5kb3Iga2VybmVsLAo+
IGFuZCBhbHNvIG1hdGNoaW5nIEcxMkEgc2luY2UgY29tbWl0IGIxMzEzMjliOWJmYiAoInBtZG9t
YWluOiBhbWxvZ2ljOgo+IEZpeCBtYXNrIGZvciB0aGUgc2Vjb25kIE5OQSBtZW0gUEQgZG9tYWlu
IikuIE5QVSBqb2JzIG9uIHRoZSBLaGFkYXMKPiBWSU0zTCBjYW4gbm93IHJ1biB0byBjb21wbGV0
aW9uLgo+Cj4gTGluazogaHR0cHM6Ly9naXRodWIuY29tL2toYWRhcy9saW51eC9jb21taXQvMjY4
ODBmODkzMmY1YTAzZmNlNTQ4MWRkZGEyOWIyZWM3ZWY0NWMxZAo+IFNpZ25lZC1vZmYtYnk6IERh
bmllbCBEcmFrZSA8ZGRyYWtlQGJheWxpYnJlLmNvbT4KCkFwcGxpZWQgZm9yIG5leHQsIHRoYW5r
cyEKCktpbmQgcmVnYXJkcwpVZmZlCgoKPiAtLS0KPiAgZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2lj
L21lc29uLWVlLXB3cmMuYyB8IDQgKystLQo+ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25z
KCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcG1kb21haW4vYW1s
b2dpYy9tZXNvbi1lZS1wd3JjLmMgYi9kcml2ZXJzL3BtZG9tYWluL2FtbG9naWMvbWVzb24tZWUt
cHdyYy5jCj4gaW5kZXggMzM4ZjcwZDc3YmYwLi43NTYwNjAzY2FiNGMgMTAwNjQ0Cj4gLS0tIGEv
ZHJpdmVycy9wbWRvbWFpbi9hbWxvZ2ljL21lc29uLWVlLXB3cmMuYwo+ICsrKyBiL2RyaXZlcnMv
cG1kb21haW4vYW1sb2dpYy9tZXNvbi1lZS1wd3JjLmMKPiBAQCAtMTk5LDggKzE5OSw4IEBAIHN0
YXRpYyBjb25zdCBzdHJ1Y3QgbWVzb25fZWVfcHdyY19tZW1fZG9tYWluIHNtMV9wd3JjX21lbV92
cHVbXSA9IHsKPiAgfTsKPgo+ICBzdGF0aWMgY29uc3Qgc3RydWN0IG1lc29uX2VlX3B3cmNfbWVt
X2RvbWFpbiBzbTFfcHdyY19tZW1fbm5hW10gPSB7Cj4gLSAgICAgICB7IEhISV9OQU5PUV9NRU1f
UERfUkVHMCwgMHhmZiB9LAo+IC0gICAgICAgeyBISElfTkFOT1FfTUVNX1BEX1JFRzEsIDB4ZmYg
fSwKPiArICAgICAgIHsgSEhJX05BTk9RX01FTV9QRF9SRUcwLCBHRU5NQVNLKDMxLCAwKSB9LAo+
ICsgICAgICAgeyBISElfTkFOT1FfTUVNX1BEX1JFRzEsIEdFTk1BU0soMzEsIDApIH0sCj4gIH07
Cj4KPiAgc3RhdGljIGNvbnN0IHN0cnVjdCBtZXNvbl9lZV9wd3JjX21lbV9kb21haW4gc20xX3B3
cmNfbWVtX3VzYltdID0gewo+Cj4gLS0tCj4gYmFzZS1jb21taXQ6IDhkN2ZlOTg4NWM2MmZjOWE5
NWJmNTVkOWRiMjQ0ZDk2NzJhOGFhZGMKPiBjaGFuZ2UtaWQ6IDIwMjYxMjAzLXZpbTNsLW5wdS1w
bWRvbWFpbi1kZDI3ZTk5Nzc5MWIKPgo+IEJlc3QgcmVnYXJkcywKPiAtLQo+IERhbmllbCBEcmFr
ZSA8ZGRyYWtlQGJheWxpYnJlLmNvbT4KPgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KbGludXgtYW1sb2dpYyBtYWlsaW5nIGxpc3QKbGludXgtYW1sb2dp
Y0BsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vbGludXgtYW1sb2dpYwo=
