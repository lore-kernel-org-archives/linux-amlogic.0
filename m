Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D5B5606A31D
	for <linux-amlogic@archiver.kernel.org>; Thu, 17 Dec 2026 04:42:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UkIyfaqJ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o2LNbTVO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KhL7QiQO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:From:References:Cc:To:
	Subject:MIME-Version:Date:Message-ID:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oWLorBMCXZZVzri2Zzqkcatrp/u3lq8sN4meGS6kyqo=; b=UkIyfaqJ+Y6PjEeyf4/h3E1zKo
	3ByOWqo+HV319UCWLEzt8PeZwqaGJqFzuYwQC/Lpb1hKRhTegETvjOudOfMsSF3cSQbgwQ0EBqj1R
	8/lSmfj0PK+yX4LtyAu5BvdDpPGvTfo7ZiQFFXvLYAQkD4dDmeZbsCCU3u+Ma5jxeciixVmBY8qQN
	BOerQqli/cweEwB7IjwXDK+vKYdEhTdD4rRPFzuQV/Hbboe0voMkw+QAK0AtPFwXRwMtpO1WVvOvK
	CB1pCKO+fkkiPm6z1K7YAKeepe3iLv8llUFweu3n+fz2sYTcNaNAEuQrrUI+3ecSKiQWn1KOvCP98
	9BRst0PQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Je-0000000FggF-3WGu;
	Thu, 17 Dec 2026 04:42:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe3Jb-0000000Fgf2-1VGH
	for linux-amlogic@lists.infradead.org;
	Thu, 17 Dec 2026 04:42:05 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3b9813529004
	for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 04:42:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=; b=o2LNbTVOHrRXZcgw
	lD2YCfpMS02u5uKcx5yeufCh03d0sCK03rR3buvxNCq7xKkmfZZCPCVM52Ukuqf8
	hn2cznsQpjC+Onx13Okl4jgvS/53s7yRtvZ0I9m9oQ7uHnAZPFxkvr/NturGEUiM
	7E2KmF/UNfxbnTwa9ULbMmeaz71MH+SoXAhZjsgq96BIFHhYp8JogNykkV+uoAhu
	4c5Mab94CSxzh4BjzD4iPxIK6RXY7p311BlqB6rDLYXwC8va0NMhNW0Z42rom7lI
	RGo1y3XVu2z9WQZ8BBEBsWpFE3e5fP3sYFbvnFoXt8VaaM/6fgvBD7wGecBwllHF
	KgPCNg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h377t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-amlogic@lists.infradead.org>; Thu, 17 Dec 2026 04:42:02 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so468566a91.0
        for <linux-amlogic@lists.infradead.org>; Wed, 16 Dec 2026 20:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797482522; x=1798087322; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=KhL7QiQO6EN1wM+RzcBX/TBwwUEoQvjePfUGfaQPP7ghhWsD7KMxDKBwXxmG8cAXX8
         sLXfpLwAoX5r8go/20rB+J6/2jzirukfGkz1PPYZEHVy6/0Uwttfdc/2wOnwOqdKMW/d
         D1WjxFhOY+XmRP5/+J8qBLkBqWHFcro7chpwNLtjxL9XPyI8auHVczz6Olf1YWeJoXux
         n9CgOKElMkGTojvCeCaja/CqCJCoB2aJ6IQ1AYYjO6DUg9ejDKyAXZsvORhLaq9XhjQk
         jEJ+UEP0EQ387eKp4ANsSM3zRd+B8jmEBOQbOkJd5jGkOekX1ASHiS4DpTcKYlgpOPJC
         hn7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482522; x=1798087322;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=R4HfMNUlSO58p5sLyat/FKpbLJB1A9BRWrGJva8DzvpxmWi++reAyQTF6xnbfN8Z1X
         DfE5LCNd8g0G4+1KWCoik0Xi/pV6pOtvFMK18deekYZSzuH6QTAvA5SueVwqBL0bZJyu
         ih6W9q6HZMqBeJZeLPp0RFZIX7imoHwhaVYBEN5O/ysUR5GUx6HKFvKrvAsWB8rvjpQr
         bWmAYBpX1/CDRO2S/7FOVv2PFVAK3TUBFNu2e6tIxlyApz5sHOI5vSVIdXlrdC1dG0/G
         oD8xQKHJCbMeJiOwU6ELCYXSpB0Qk20yQDXCBs71CTDRxy2C0ILcoOYqp07larUNswQy
         mLUw==
X-Forwarded-Encrypted: i=1; AL+hErHjjZPevSid3p35WVr5fFpNwyItrjsOtBHfYjs5qALS8/oPo0WbztK9/RlpdoIIohABrqMFuqo+BcWlOmXO@lists.infradead.org
X-Gm-Message-State: AB4q+uGunWvSMHFTiQtQ+XgEoDT0y+3p6kSppU/8EshdlNs97GoMEHo+
	4fz4W7F+yAi0+VPxAGgkXNDr2357iB4wwzWvApGy7nYEKPzdu6p/YpKI7R3j5wx/7rHSKLifytF
	VM686OhQbQn1mn1W0INZyNy9G2WReqBkgqCjLVPzCUYPLg6fjywrm0CO50khFoiikzUgtjtbmlQ
	==
X-Gm-Gg: AZFdTZfS0cfr6hWEGNKL/8f0Q1b5rqFOiEstyQIt9etpceQSqMz91eRiHwwaDTEOFs2
	SWC4TU2cJ52AbbMLb2Y2EQvGq2EFHqGfC26xfjy5fZY7KAZzweDk7G8ZiOenqOSslEosGw6OCga
	0r9rKgGcshlVEgXsXWdqTKeJ6NN1SJJSHIobjQ9aCUUkEpHLF/j5kePITomPyswyfCMJkMD9v4R
	PhTuFxoOudiWmUI1Kz5+rZG26AfCO1DD5vz3W17qN0hCD4whwzuENV+3QnChpO7XH9/HG0SLGjb
	7lJXgxN335w0aPNmdXs3/Xy5HNUQL+yd9xIG7TyyDrw2upvQfYtlk7c3PLrxojQdACrbi/RdE7k
	rpdEbXgT1nXCdcW3bxHrT4i18vvUYfFnBUqb1p+06ZCUrUuImcJzuaoiM/hlALEJvOLY7kcudBC
	4kHRzTmCmVJ+0UZvV3
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497296a91.14.1797482521843;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497266a91.14.1797482521424;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm13890008a91.10.2026.12.16.20.41.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Message-ID: <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:11:55 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>,
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
 <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
 <20261216-205045-re-4fed118c@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216-205045-re-4fed118c@iav.lv>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfX8C4HWMS3MAoC
 XGS2CRjkCbupRi45DrJEoOpoKjYdvV4POs0KxGjxs4BI1ZDn2drZcFBH901n0gwGULohbEu1RAy
 PqhgrRodmq8vsl0SbGRCErnP2qUU+PbqcLCXb2o3PAOAkWSwW431wQbaH1wBNGWk4XMQBRkxEGf
 NlQu7ZYlESVkCd21t36ycSkZSVi2Fd0EeDuJV+GtT0Ac/utuwkFUdX28FJigaLWU+enM1fei1fX
 aa4Q0ju5Zk7asgdHgINEqdi+BHdXKxu30b8k3Lj60Uu1oB7W/Oz3rfBJZm9+AemTCfPowm+iGtG
 OahzjWxd6I513hzO1zT+wJC+/0A+MrQ59wcIB/cT43m/313dyUu4oHLltKOv8qa2iWApNJv+xnA
 2aEFz1ZxGHsYsJWnANMPvLn91NHmveL2vaqvrfG+jtTuuPqNg9KWjmn/zjrg025fiYGrSw6aAT5
 UBRw7V5QKxpmwHAv+HQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfX22lgwnmO8Vrl
 5OI3ahyAGPPo3CquSp+2BHlozOM+JNfcO/VPR33VfZcUqM1QClzi/KQ1x7dppp9N5vjMztWxYcN
 ZK/Ieq9EzALrOclZEVdSGSCD6NM7ma4=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23681a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YULWjUI1_4xt_-b-a0UA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: MpEnvxLe3-MW9ZLXc4GPrWsfT3NhBcnA
X-Proofpoint-GUID: MpEnvxLe3-MW9ZLXc4GPrWsfT3NhBcnA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_204203_406199_E712AD23 
X-CRM114-Status: GOOD (  17.64  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CgpPbiAxMi8xNy8yMDI2IDEyOjMzIEFNLCBJZ29yIFZlbGtvdiB3cm90ZToKPiBPbiBXZWQsIERl
YyAxNiwgMjAyNiBhdCAxNDoyOCArMDUzMCwgS3Jpc2huYSBDaGFpdGFueWEgQ2h1bmRydSB3cm90
ZToKPj4gT24gMTIvMTIvMjAyNiAxOjA3IEFNLCBJZ29yIFZlbGtvdiB2aWEgQjQgUmVsYXkgd3Jv
dGU6Cj4+PiBPbiBTTTEgdGhlIGNvbnRyb2xsZXIgc2l0cyBpbiB0aGUgUENJRSBwb3dlciBkb21h
aW4sIHdoaWNoIGdlbnBkCj4+PiBzd2l0Y2hlcyBvZmYgaW4gdGhlIG5vaXJxIHN1c3BlbmQgcGhh
c2UuICBUaGUgZHJpdmVyIGhhcyBubyBQTQo+Pj4gY2FsbGJhY2tzLCBzbyB0aGUgY29udHJvbGxl
ciBjb21lcyBiYWNrIHVucHJvZ3JhbW1lZCBhbmQgdGhlIGZpcnN0Cj4+PiBjb25maWcgYWNjZXNz
IHRvIHRoZSBSb290IFBvcnQgYWZ0ZXIgcmVzdW1lIGhhbmdzIHRoZSBDUFUuCj4+IElmIGdlbnBk
IGlzIHBvd2VyaW5nIG9mZiB0aGVuIHlvdSBjYW4gdXNlIEdFTlBEX0ZMQUdfQUxXQVlTX09OIG9u
IHRoYXQgcG93ZXIKPj4gZG9tYWluLgo+IFRoZSBmbGFnIGlzIHBlciBkb21haW4uIGdlbnBkIHJl
cXVpcmVzIGFuIGFsd2F5cy1vbiBkb21haW4gdG8gYmUgb24gYXQKPiBpbml0LCBzbyBtZXNvbi1l
ZS1wd3JjIHdvdWxkIGhhdmUgdG8gcG93ZXIgdGhlIFBDSUUgZG9tYWluIGF0IHByb2JlIG9uCj4g
ZXZlcnkgU00xIGJvYXJkLCBhbHNvIHdoZXJlIFBDSWUgaXMgZGlzYWJsZWQsIGFuZCBnZW5wZCB3
b3VsZCBuZXZlcgo+IHN3aXRjaCBpdCBvZmYuIFNldHRpbmcgdGhlIGZsYWcgb25seSB3aGVuIHRo
ZSBib290bG9hZGVyIGxlZnQgdGhlCj4gZG9tYWluIG9uLCBhcyB0aGUgZHJpdmVyIGRvZXMgZm9y
IFZQVSwgbWFrZXMgdGhlIGZpeCBkZXBlbmQgb24gdGhlCj4gYm9vdGxvYWRlci4KSSB3b3VsZCBz
dWdnZXN0IHRvIHNlZSB0aGlzIHNlcmllcyBbMV0gYW5kIGluY29ycG9yYXRlIGdlbnBkIHBhdGNo
ZXMsIHdoaWNoCmFsbG93cyB0aGUgY29udHJvbGxlciBkcml2ZXIgdG8gZGVjaWRlIHRvIHR1cm4g
b2ZmIG9yIHR1cm4gb24gdGhlIEdEU0MgdG8geW91cgpzZXJpZXMuCgpbMV3CoFtQQVRDSCB2MiAw
LzldIGNsazogcWNvbTogZ2RzYzogQWxsb3cgVVNCIGFuZCBQQ0llIEdEU0NzIHRvIHN0YXkgZW5h
YmxlZAphY3Jvc3Mgc3VzcGVuZCAtIEphZ2FkZWVzaCBLb25hCjxodHRwczovL2xvcmUua2VybmVs
Lm9yZy9hbGwvMjAyNjEyMDgtdXNiLXBjaWUtZ2RzYy1zdXNwZW5kLXYyLTAtOWQ5ZWYyZTQ4NDM0
QG9zcy5xdWFsY29tbS5jb20vPgoKLSBLcmlzaG5hIENoYWl0YW55YS4KPiBIaWJlcm5hdGlvbiB3
b3VsZCB0aGVuIHJlbHkgb24gdGhlIGJvb3Qga2VybmVsOiB0aGUgYm9hcmQgaXMgcG93ZXJlZAo+
IG9mZiBvciByZXNldCBhZnRlciB0aGUgaW1hZ2UgaXMgd3JpdHRlbiwgYW5kIG9uIHJlc3RvcmUg
dGhlIGNvbnRyb2xsZXIKPiBpcyBhcyB0aGUgYm9vdCBrZXJuZWwgbGVmdCBpdC4gT24gU00xIHRo
ZXNlIGNhbGxiYWNrcyBoYW5kbGUgYm90aC4KPgo+IElnb3IKCgpfX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51eC1hbWxvZ2ljIG1haWxpbmcgbGlzdAps
aW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2ljCg==
