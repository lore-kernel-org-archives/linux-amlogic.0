Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27EB9606A329
	for <linux-amlogic@archiver.kernel.org>; Tue,  1 Dec 2026 03:16:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wW7UZlgk;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=amlogic.com header.i=@amlogic.com header.a=rsa-sha256 header.s=selector1 header.b=zqU8ne0H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Content-Type:
	Content-Transfer-Encoding:List-Subscribe:List-Help:List-Post:List-Archive:
	List-Unsubscribe:List-Id:MIME-Version:In-Reply-To:From:References:Cc:To:
	Subject:Date:Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=01k1uNKayZJ3gaaNrm0tvUMfYoltVpYWCOihpYKarOA=; b=wW7UZlgknDR487ZTMLGLvmQsy4
	U9+gKmevHOXMmsuYtTbCMLya0HMmLggYNqDMrhFHra/9WyCAw+CkQEALlclu6xfCvNdm1p+SjBkHf
	7mcJXV5TaKL6rXtNcRC2ub0qAXNaFXHvlPVJ75UhFy7VyELr598eFFQq/mG6l9+TMRqFJEgYUBOea
	WuGoySipA/ANIjofN1bVLdvgDMzz2/9vH4wHmPaFbSTgfFtufiCpp4wcqoRdyz55271F1GJcZwyYc
	9NXpHgcUVHxHe1M353h+HK5H11KUAgCnERRHk03hUf5TFPtrfnvKVAbDSrc/Q7zhkikqQ4SNNo715
	AImkeySw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYELb-00000006Qk7-3e5S;
	Tue, 01 Dec 2026 03:16:05 +0000
Received: from mail-japaneastazlp170120005.outbound.protection.outlook.com ([2a01:111:f403:c405::5] helo=TYPPR03CU001.outbound.protection.outlook.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYELY-00000006Qi7-2lVt
	for linux-amlogic@lists.infradead.org;
	Tue, 01 Dec 2026 03:16:02 +0000
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QpYunmMtyITofL/LIaXWGZgILqtbaXtyAI4wgDcWxnfUqBnDw19PkbSsUWRNuDhHv7ldRld6/+ifhTDrXGP51q6lmmXFyBuoPae5SLDKhW/tPRWgaYDXTgropzykIGtgpfBPT1438feH0JXtDYRt9LNEUfL3WaO3/SYn7SPyoBIAteSNmkTuJE7I6S+nlHMveUbu4V5oMUJBUTkkp5sK1jIwJ1br7mxCATu5BTc1sMOG+vzNbAma5er0kEwWztHd7vdUxgb7B8RpSApJnSZPA7W7LsUSt78ZsumcZR6xxiifKIo2B8BDYfdjOClr1itC0Rtjgd+lOAi01fDhzvyVow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=adBbOm0R6ZmDzKpiqpWA+zAcPWhTsb7PJuLcgMXuEaU=;
 b=gPunqO+aIaMQm+sWxqQs6HmINJ1jU/tKfSohww4XSVglSIGA1WZBytz0VoX4pFLE7QmHSDfhM54TmE8iwOZKQ8ToUe0CIGQIWjZ8gQ9RCshDJ60+Rn+iSlGLoOhDUPJsMlJma6F3WYawcDHtTfUYM3Gia/iTvgIkYVIUxQHnFWdFo30h90KMAdY66UVlreJG8Nma8kfVnLvGOnfDxP28jhGZAd7sp3xL0EoR8kc5ZGKuXpDi3r+Z5XSaWDevJ5L+gY9ZOjEdaCT/Rbjg9Csx/qkVrWCZPjGcILcnGfcz2pD91ec/NWEkPxgXOwSFdEUTT0RaJY9yMdQs9B82YN0hag==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amlogic.com; dmarc=pass action=none header.from=amlogic.com;
 dkim=pass header.d=amlogic.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amlogic.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=adBbOm0R6ZmDzKpiqpWA+zAcPWhTsb7PJuLcgMXuEaU=;
 b=zqU8ne0Hdo8IZV8nt9HMH3rSxvGbrJQZUaDFx9M/6CD4Gd17OF0Vl/OzVp1F74bjto7T/4Mi575orBlFDtnd0m87gofdR/b4EnvrRN+Mia1lxiJ31bn1FZt8hEGRZIuDa4MmVsEqz1tpFciLRy9sbEreJvy+lID3RyOLTzK8rh7ydHpEKrp1iID1uBjhG08pB7syGzs9Wkwko3ROeBqn8hmxO/lVTjFfVHDkX6GxBbPgdA1mDGcDcaEnUEVe71+VIOAsjyOy+H96VqqV3kcQ1WY3UEc7r84h2hO0hBJloImv3emHiBtpA+R0+AuLate+ojR9cW8cTAWzoyqd7GLO5g==
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com (2603:1096:400:289::14)
 by OSNPR03MB9539.apcprd03.prod.outlook.com with HTTP via P2P; Tue, 1 Dec 2026
 03:15:53 +0000
Received: from TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4]) by TYZPR03MB6896.apcprd03.prod.outlook.com
 ([fe80::78d4:9dee:2e32:d1e4%7]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 03:15:53 +0000
Message-ID: <0ca7f8db-1c03-4559-b6a2-bcfc11cd0fe8@amlogic.com>
Date: Tue, 1 Dec 2026 11:15:48 +0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] pwm: meson: add the PWM count driver data
Content-Language: en-US
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-amlogic@lists.infradead.org,
 robh@kernel.org, conor+dt@kernel.org, neil.armstrong@linaro.org
References: <20261130-s6-s7-pwm-v5-0-396935d2987d@amlogic.com>
 <20261130-s6-s7-pwm-v5-2-396935d2987d@amlogic.com>
 <sashiko-outbox-241019@kernel.org> <aw18Za1zi5XLNV4r@monoceros>
From: Xianwei Zhao <xianwei.zhao@amlogic.com>
In-Reply-To: <aw18Za1zi5XLNV4r@monoceros>
X-ClientProxiedBy: SG2PR06CA0233.apcprd06.prod.outlook.com
 (2603:1096:4:c8::10) To TYZPR03MB6896.apcprd03.prod.outlook.com
 (2603:1096:400:289::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-TrafficTypeDiagnostic: TYZPR03MB6896:EE_|OSNPR03MB9539:EE_
X-MS-PublicTrafficType: Email
client-request-id: 8c1261a0-d4bb-416d-9b53-6a222abfa4ed
request-id: 09648cb5-8e59-47fe-838e-08df4f596868
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|1800799024|376014|56012099006|10067099003|261028144727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|18002099003|22082099003|11063799006|5023799004|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: nKLqQisBdltXbSC5KAjoIi+N+hqpUpMi6b6KsK5N5o8lUasYAfwln6a6/GHEcsiywHMo8fONjUnsESx51Ol82P8c+OdecGkcy3llKY4DV3QwxSxrTKGyYXP3xy8EN13JigUGWFkFY8Tv/aYZ/chRDAzesMuMEYGXegN3H96Q9AXUg77rtiDwdmHbGtsP5US9Ehx4b+3RANOp58rlztMcNb4LILVTrfZoeW9Lynnv37NrNmXwzTe9m8FYFJqIeViEtr0PIEkAah8vmEvjgIP705/5JA3vUYqEcD7YYujMNXvUw7VrwXnl+IS7Y+Iz/HKVAaQ3HgFpFnXMUtUhoVc3GssHg2jFIEQiDIWQLIXBTBcsrmZR/zRyV1bOHyWL/9RSCyhF8XOB7IRcF0yIecR5WE6oq73wUg9wWZEAsxuwDQrxhAqXtPCEbUHqG2J2A05X2P8mm6WkmS9ptljWWifaTP5h2uYsCj1Ul2CWlLGRDol3zo/7P/aObK92GMst7G1KyToWLzi6PrfTyQ+I18xaBBfrttZ3QJLa8u0czAdAROOWgJQvCq5DSWhR2FxeasqvpyvKUQDK7zRcAf8GtK7LYVM4S6fAkZv92UvBmQ9DTaM=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(376014)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(5023799004)(4143699003)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R2FjcTQveWROc0dHM2dXUVZkNkVlcHY4VDVJN3h3Y1YzZ05rL3UyVkpKSEI5?=
 =?utf-8?B?SktrNjVtV3lwOWpWSlBUUmh1dTdCdGpuZ0huRE9rczM4QTBCRjNzbFJJSGNu?=
 =?utf-8?B?cXhVREMyRUdaTWUreDVLZkJ4M01xV1dDdjRzb2dVRUhOOUtQWVZObGZremlT?=
 =?utf-8?B?WVJLOEprc01CYzhsR0s2YnVqSVYzZ2MwaUQwV29tTTlMdG1iYXdUSVFrKzBY?=
 =?utf-8?B?emo4NWFuWDYybEw2Z24vdGpWVW4vUVJ2SGpQWE8wRkhxd01RZ0p4TVhUUXdO?=
 =?utf-8?B?dSsrM1RVblhaenpLcE95NTJERS9IOUduanlnRU9Pck1tcG9SNkRuWmNrVk9q?=
 =?utf-8?B?amYxbmpDQUZ3VCtmczdsT0JEUXF0SDUrMi9QM1ZBYzdWMm9KeUVqT2VZZkly?=
 =?utf-8?B?RFVaVGlnc3JuS1VuVGNFenBhRSt6NXVFTE1tTlZsb0VlNFl0V3ZUZnl3Z3pS?=
 =?utf-8?B?ZjZPZUdmQ3VDcmZPNU1XTXpSaFRpNDlCOHI4TzhkQWxuRnlqNkhzS3NqOVJF?=
 =?utf-8?B?ZE5xU0dDM2ZXUW41cHk1ZUkvTEl6d3EzcVkxbGJnZnlDb0o1RTlXU1MxQ1hK?=
 =?utf-8?B?NVdUVEhOVU1NUmNnUWUzTlF6UG8vZHFBQW1IV0ZkM1ZUd203aHdOZFUwUnpJ?=
 =?utf-8?B?VjdnSUtodmxGTk55OVpOanY2cjVvNXB3TDhjWEFSWUdiMVdtWjVsbDdvVi9C?=
 =?utf-8?B?VTFFTWFGcUZuT1NGS1hmZVl0ank1S0liVHdNMDRQeURaYmc4bnVIUU42eE1G?=
 =?utf-8?B?TEVHWWloRGg3RHE4VklOVURoSngzSnJIUHkrZnF5cm50RXRRL050enpXRHhv?=
 =?utf-8?B?aU44WVVGY2JXWGJZUU9oLzhuS0RJUFRDbGlZUVIrUXBhbG1ramIzS1ZTR1Zq?=
 =?utf-8?B?ZTNUSzlyRk41eTdCZ25Cb0RjelI2alp1dVB2NFhRSXd5N1N0RHJRZWhzOFBr?=
 =?utf-8?B?elQwTDhMWUI0bHJ4OVkvZjliU29EYjZlNzBPaGdlM2VVM2ZKZlVOd3RRYVE1?=
 =?utf-8?B?UXovaGF3TGNvQkIzQTE3VWZwS3U0NW4va0dWenY4WVJXQXYyVG4zWklyTmY0?=
 =?utf-8?B?MXdqUEZoZUx1bkpmNlpVMmlNMEFzWmFFT0RUUUFFWWNoNnNYYjA3OHZRV3U0?=
 =?utf-8?B?NTJGUlJJUk15QlNlZk92UXZuUldPbElmeURBcHBIYkRFOHhnd2pnejcvOFND?=
 =?utf-8?B?Y09CTUhKM1hQcElSZUpHaExnSzdlUjBvWHF1cGp3K1lOZXEvZThZM29EY2hl?=
 =?utf-8?B?ZUxrUVVZYWxJOGNqU2tFZ0lCWG5mbEZwSTBRdGdnaVpmcUgxOXhLay9TdzdD?=
 =?utf-8?B?UEFpWkM2SFlhbjZMS0h0bmlLNjkzWE16SVkrRDhYYkExdXJsaUNoQ1VKL24z?=
 =?utf-8?B?L3Y1UWVkMndZNUhwaFV2a0FFYTNKK3R3VDVyWCtCUy9CTkw4clNpUUJLeDdo?=
 =?utf-8?B?S01jc0RvVXgvSWI0ZE05elB4Nzg5V3VMWnVRR09Nbk43RGRwcjNEeWk2TDJz?=
 =?utf-8?B?aDNweVpOZ2xaN2NZSENRWnNOY3I2NTFvM0VhbmVGL3lMK0dGNFo0WktoYnVB?=
 =?utf-8?B?RTF6dmx3c0dxK2pGOS9Ec3F6WTFCb3hYZmFqOFhzRmVxZ3pPZDlESUh0b1Bh?=
 =?utf-8?B?UHNEUjhySkVUODMwQzNHUVAxWWV5YlNiSmk0cCs0UjdXRS9vMlJuYVNwbTF2?=
 =?utf-8?B?T1BhUG5YVVlwN2ljcURMaDRMeXVMNzNDck5ET1orSWdhNnFQcXNEN2xwNXc4?=
 =?utf-8?B?ZFZKSks0VkhCRE53b29GcFMxK3pNdk4rbGVpL1NJNkdtQ3VzendBbHRjUGM4?=
 =?utf-8?B?c3lrUkQrNXNHSXpQOE1uNFRYcHRGVGEwL1NCZ1FpSEVTN2phclRCL0NLWmVp?=
 =?utf-8?B?b3pJZVZiOURia0VUaTYvNUtZcDUxTUxta1NudVFWTzZtSms0MGJRcUtpcmZW?=
 =?utf-8?B?MHJjeVNVZmQyQ3p6Sk5Id2V2NTZLM0ZhQ0FtMnljT1YwMkpGdlRkOW1oY0ZN?=
 =?utf-8?B?R1hsWDYrMXROR2lzbTJzbkNVMVVudXFWUVN3TWt1R1BkeUlRZlJnQWhYN090?=
 =?utf-8?B?dkZSWGFGWjVKaVJmbW51RC9DcmllZStQZCt3T3dITEdzb2NueUxHMkJqVW05?=
 =?utf-8?B?amU3L1EydWtFUEM5UjFKa3NCMGhCV2pKZE5DRW93bnBxaFpQOEgwa2JOK0Jz?=
 =?utf-8?B?RlNVb3dkSzlibXBDdEhjVE1yOUorV3A0bnBxWDZOc2Z6MzdXbHA3Mm54aFBn?=
 =?utf-8?B?eEVPd0w1SFRNbS9icE9oRW1vZlh1QllCdnZXRzdkeVVQdm5ZWmVQZTU3V0sw?=
 =?utf-8?B?ZDY1NGVPWk1rc3FlbFhmcDEyL01DVEM2M1JqVnpvZzQxQkJtbW4vZz09?=
X-OriginatorOrg: amlogic.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 09648cb5-8e59-47fe-838e-08df4f596868
X-MS-Exchange-CrossTenant-AuthSource: TYZPR03MB6896.apcprd03.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 03:15:53.4549
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 0df2add9-25ca-4b3a-acb4-c99ddf0b1114
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j965aK+2MIwuhXgcat0VadEqxfru+cJ23L8Z7Nay81PV3GmupmZ019mIBIkLoqi38a/mVtNwAzLJuZpowYefxdD0VciQO/DCPbm4djAClGk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: OSNPR03MB9539
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_191600_717575_6E6F99B4 
X-CRM114-Status: GOOD (  19.67  )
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Sender: "linux-amlogic" <linux-amlogic-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SGkgVXdlLAogICAgVGhhbmtzIGZvciB5b3VyIHJldmlldy4KCk9uIDIwMjYvMTEvMzAgMjE6NDIs
IFV3ZSBLbGVpbmUtS8O2bmlnIHdyb3RlOgo+IAo+IE9uIE1vbiwgTm92IDMwLCAyMDI2IGF0IDEy
OjA2OjQ0UE0gKzAwMDAsc2FzaGlrby1ib3RAa2VybmVsLm9yZyAgd3JvdGU6Cj4+IFRoYW5rIHlv
dSBmb3IgeW91ciBjb250cmlidXRpb24hIFNhc2hpa28gQUkgcmV2aWV3IGZvdW5kIDIgcG90ZW50
aWFsCj4+IGlzc3VlcyB0byBjb25zaWRlcjoKPj4gLSBbTG93XSBwd206IG1lc29uOiB1bnJlcGxh
Y2VkIFhZWiBwbGFjZWhvbGRlciBhbmQgaW5jb21wbGV0ZSBjb21taXQKPj4gICAgbWVzc2FnZQo+
PiAtIFtMb3ddIHB3bTogbWVzb246IHVuYWRkcmVzc2VkIHY0IGZlZWRiYWNrIG9uIE1FU09OX05V
TV9QV01TIGFuZCBYWVoKPj4gICAgcGxhY2Vob2xkZXIKPj4gLS0KPj4KPj4gY29tbWl0IGRjNjNj
ZGI4OGNjNmJmYWJmNWNjNzBlYjhmNjY0Y2RlZDlhMTEzZDMKPj4gQXV0aG9yOiBYaWFud2VpIFpo
YW88eGlhbndlaS56aGFvQGFtbG9naWMuY29tPgo+Pgo+Pj4gcHdtOiBtZXNvbjogYWRkIHRoZSBQ
V00gY291bnQgZHJpdmVyIGRhdGEKPj4+Cj4+PiBUbyBwcmVwYXJlIGFkZGluZyBzdXBwb3J0IGZv
ciBYWVogd2hpY2ggZG9lc24ndCBoYXZlIDIgYnV0IDEKPj4+IFBXTSBvdXRwdXRzLCBtYWtlIHRo
ZSB2YXJpb3VzIGxvb3BzIGl0ZXJhdGVyIHVzaW5nIGNoaXAtPm5wd20KPj4+IGluc3RlYWQgb2Yg
dGhlIGNvbnN0YW50IE1FU09OX05VTV9QV01TLgo+Pj4KPj4+IFJldmlld2VkLWJ5OiBBbGV4YW5k
cmUgTWVyZ25hdDxhbWVyZ25hdEBiYXlsaWJyZS5jb20+Cj4+PiBTaWduZWQtb2ZmLWJ5OiBYaWFu
d2VpIFpoYW88eGlhbndlaS56aGFvQGFtbG9naWMuY29tPgo+PiBbU2V2ZXJpdHk6IExvd10KPj4g
VGhlIGNvbW1pdCBtZXNzYWdlIHN0aWxsIGNvbnRhaW5zIHRoZSBsaXRlcmFsIHBsYWNlaG9sZGVy
ICJYWVoiIGluc3RlYWQgb2YKPj4gbmFtaW5nIHRoZSB0YXJnZXQgQW1sb2dpYyBTb0NzIChTNiwg
UzcgYW5kIFM3RCkgYW5kIGhhcyBhIHR5cG8gaW4KPj4gIml0ZXJhdGVyIi4gIEl0IGFsc28gb21p
dHMgdGhhdCB0aGlzIHBhdGNoIGFkZHMgbnB3bSB0byBzdHJ1Y3QKPj4gbWVzb25fcHdtX2RhdGEs
IHNldHMgLm5wd20gPSAyIGZvciBleGlzdGluZyB2YXJpYW50cywgYW5kIHBhc3Nlcwo+PiBwZGF0
YS0+bnB3bSB0byBkZXZtX3B3bWNoaXBfYWxsb2MoKSBpbiBtZXNvbl9wd21fcHJvYmUoKS4KPiBU
aGUgdHlwbyBpcyBtaW5lLCBwbGVhc2Ugc3RpbGwgZml4IGl0IPCfmYIKPiAKCldpbGwgZG8uCgo+
Pj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvcHdtL3B3bS1tZXNvbi5jIGIvZHJpdmVycy9wd20vcHdt
LW1lc29uLmMKPj4+IGluZGV4IDNhMjhjODUzMDg5ZjguLjQyMmFhOGJiMjBiNDQgMTAwNjQ0Cj4+
PiAtLS0gYS9kcml2ZXJzL3B3bS9wd20tbWVzb24uYwo+Pj4gKysrIGIvZHJpdmVycy9wd20vcHdt
LW1lc29uLmMKPj4+IEBAIC0xMDgsNiArMTA4LDcgQEAgc3RydWN0IG1lc29uX3B3bV9kYXRhIHsK
Pj4+ICAgCWludCAoKmNoYW5uZWxzX2luaXQpKHN0cnVjdCBwd21fY2hpcCAqY2hpcCk7Cj4+PiAg
IAlib29sIGhhc19jb25zdGFudDsKPj4+ICAgCWJvb2wgaGFzX3BvbGFyaXR5Owo+Pj4gKwl1OCBu
cHdtOwo+Pj4gICB9Owo+Pj4gICAKPj4+ICAgc3RydWN0IG1lc29uX3B3bSB7Cj4+PiBAQCAtNDQw
LDcgKzQ0MSw3IEBAIHN0YXRpYyBpbnQgbWVzb25fcHdtX2luaXRfY2xvY2tzX21lc29uOGIoc3Ry
dWN0IHB3bV9jaGlwICpjaGlwLAo+Pj4gICAJY2hhciBuYW1lWzI1NV07Cj4+PiAgIAlpbnQgZXJy
Owo+Pj4gICAKPj4+IC0JZm9yIChpID0gMDsgaSA8IE1FU09OX05VTV9QV01TOyBpKyspIHsKPj4+
ICsJZm9yIChpID0gMDsgaSA8IGNoaXAtPm5wd207IGkrKykgewo+PiBbIC4uLiBdCj4+Cj4+PiBA
QCAtNjk5LDkgKzcxMCwxMCBAQCBzdGF0aWMgaW50IG1lc29uX3B3bV9wcm9iZShzdHJ1Y3QgcGxh
dGZvcm1fZGV2aWNlICpwZGV2KQo+Pj4gICB7Cj4+PiAgIAlzdHJ1Y3QgcHdtX2NoaXAgKmNoaXA7
Cj4+PiAgIAlzdHJ1Y3QgbWVzb25fcHdtICptZXNvbjsKPj4+ICsJY29uc3Qgc3RydWN0IG1lc29u
X3B3bV9kYXRhICpwZGF0YSA9IG9mX2RldmljZV9nZXRfbWF0Y2hfZGF0YSgmcGRldi0+ZGV2KTsK
Pj4+ICAgCWludCBlcnI7Cj4+PiAgIAo+Pj4gLQljaGlwID0gZGV2bV9wd21jaGlwX2FsbG9jKCZw
ZGV2LT5kZXYsIE1FU09OX05VTV9QV01TLCBzaXplb2YoKm1lc29uKSk7Cj4+PiArCWNoaXAgPSBk
ZXZtX3B3bWNoaXBfYWxsb2MoJnBkZXYtPmRldiwgcGRhdGEtPm5wd20sIHNpemVvZigqbWVzb24p
KTsKPj4gW1NldmVyaXR5OiBMb3ddCj4+IEFzIHJlcG9ydGVkIGJ5IFV3ZSBLbGVpbmUtS8O2bmln
IG9uIHY0IFsxXSwgY2FuIE1FU09OX05VTV9QV01TIGJlIGRyb3BwZWQgaW4KPj4gdGhpcyBjb21t
aXQgbm93IHRoYXQgdGhlIGNoYW5uZWwgY291bnQgY29tZXMgZnJvbSBwZGF0YS0+bnB3bT8KPj4g
ZHJpdmVycy9wd20vcHdtLW1lc29uLmMgc3RpbGwgZGVmaW5lcyBNRVNPTl9OVU1fUFdNUyB0byBz
aXplCj4+IG1lc29uX3B3bV9wZXJfY2hhbm5lbF9kYXRhW10gYW5kIG1lc29uLT5jaGFubmVsc1td
Lgo+Pgo+PiBbMV1odHRwczovL2xvcmUua2VybmVsLm9yZy9yL2F3MDFPQUl5NGdHalh2RElAbW9u
b2Nlcm9zCj4gT2ggd293LCBJIGRpZG4ndCBrbm93IHRoYXQgU2FzaGlrbyByZWZlcnMgdG8gb3Ro
ZXIgcmV2aWV3cy4gVGhhdCdzCj4gc3Ryb25nLiBJIGd1ZXNzIHRoYXQgbWVhbnMgdHJvdWJsZSBp
ZiBucHdtID4gMiwgdGhpcyBpcyBleGFjdGx5IHRoZQo+IGZhaWx1cmUgSSBoYWQgaW4gbWluZCB3
aGVuIEkgYXNrZWQgZm9yIGRyb3BwaW5nIE1FU09OX05VTV9QV01TLiBNYXliZQo+IGFkZCBhbiBh
c3NlcnQgKEJVR19PTj8pIHRvIGNhdGNoIHRoYXQ/Cj4gCkkgd2lsbCBhZGQgaWYgKG5wd20gPiAy
KSByZXR1cm4gLUVJTlZBTCwgIEJVR19PTiBpcyB0b28gaGVhdnkuCj4gQmVzdCByZWdhcmRzCj4g
VXdlCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpsaW51
eC1hbWxvZ2ljIG1haWxpbmcgbGlzdApsaW51eC1hbWxvZ2ljQGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1hbWxvZ2lj
Cg==
